-- ==============================================================================
-- Rafigni MVP Supabase Schema Definition
-- ==============================================================================
-- Best Practices applied:
-- 1. UUIDs for all primary keys
-- 2. Foreign keys with appropriate delete cascading
-- 3. Strict Row Level Security (RLS) to prevent unauthorized access
-- 4. Timestamp constraints and automatic timezone handling
-- 5. Trigger for automatic profile creation on user signup
-- 6. Indexes on frequently queried columns

-- Enable UUID extension (required for uuid_generate_v4)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 1. PROFILES TABLE (Extends auth.users)
CREATE TABLE public.profiles (
    id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
    name TEXT,
    email TEXT,
    phone_number TEXT,
    avatar_url TEXT,
    is_verified BOOLEAN DEFAULT FALSE NOT NULL,
    rating DECIMAL(2,1) DEFAULT 0.0,
    total_rides INTEGER DEFAULT 0,
    km_traveled INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 2. RIDES TABLE
CREATE TYPE ride_status AS ENUM ('scheduled', 'in_progress', 'completed', 'cancelled');
CREATE TYPE ride_type AS ENUM ('shared', 'private', 'luxury', 'women_only');

CREATE TABLE public.rides (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    driver_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
    origin TEXT NOT NULL,
    destination TEXT NOT NULL,
    departure_time TIMESTAMP WITH TIME ZONE NOT NULL,
    price DECIMAL(10, 2) DEFAULT 0.0,
    available_seats INTEGER NOT NULL CHECK (available_seats >= 0),
    ride_type ride_type DEFAULT 'shared' NOT NULL,
    status ride_status DEFAULT 'scheduled' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    CONSTRAINT check_departure_time CHECK (departure_time > created_at - interval '1 hour')
);

-- 3. RIDE REQUESTS (Bookings)
CREATE TYPE request_status AS ENUM ('pending', 'accepted', 'rejected', 'cancelled');

CREATE TABLE public.ride_requests (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    ride_id UUID REFERENCES public.rides(id) ON DELETE CASCADE NOT NULL,
    passenger_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
    status request_status DEFAULT 'pending' NOT NULL,
    seats_requested INTEGER DEFAULT 1 CHECK (seats_requested > 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL,
    UNIQUE(ride_id, passenger_id)
);

-- 4. INBOX / MESSAGES (Chat system)
CREATE TABLE public.messages (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    sender_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
    receiver_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
    content TEXT NOT NULL CHECK (char_length(TRIM(content)) > 0),
    is_read BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);


-- ==============================================================================
-- AUTO-UPDATING TIMESTAMPS
-- ==============================================================================
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = timezone('utc'::text, now());
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_profiles_updated_at BEFORE UPDATE ON public.profiles FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_rides_updated_at BEFORE UPDATE ON public.rides FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();
CREATE TRIGGER update_ride_requests_updated_at BEFORE UPDATE ON public.ride_requests FOR EACH ROW EXECUTE PROCEDURE update_updated_at_column();

-- ==============================================================================
-- AUTO-CREATE PROFILE TRIGGER FOR NEW SIGNUPS
-- ==============================================================================
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.profiles (id, email, name)
  VALUES (
      new.id, 
      new.email, 
      new.raw_user_meta_data->>'name'
  );
  RETURN new;
END;
$$ language 'plpgsql' security definer;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE PROCEDURE public.handle_new_user();


-- ==============================================================================
-- INDEXES FOR PERFORMANCE
-- ==============================================================================
CREATE INDEX idx_rides_driver_id ON public.rides(driver_id);
CREATE INDEX idx_rides_departure_time ON public.rides(departure_time);
CREATE INDEX idx_rides_status ON public.rides(status);
CREATE INDEX idx_rides_type ON public.rides(ride_type);

CREATE INDEX idx_ride_requests_ride_id ON public.ride_requests(ride_id);
CREATE INDEX idx_ride_requests_passenger_id ON public.ride_requests(passenger_id);

CREATE INDEX idx_messages_sender_id ON public.messages(sender_id);
CREATE INDEX idx_messages_receiver_id ON public.messages(receiver_id);
CREATE INDEX idx_messages_conversation ON public.messages(sender_id, receiver_id, created_at DESC);


-- ==============================================================================
-- ROW LEVEL SECURITY (RLS) POLICIES
-- ==============================================================================
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.rides ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ride_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;

-- Profiles: Anyone authenticated can read basic profiles. Users can only update their own.
CREATE POLICY "Public profiles are viewable by authenticated users" 
ON public.profiles FOR SELECT TO authenticated USING (true);

CREATE POLICY "Users can insert their own profile" 
ON public.profiles FOR INSERT TO authenticated WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update own profile" 
ON public.profiles FOR UPDATE TO authenticated USING (auth.uid() = id);

-- Rides: Anyone can read rides. Drivers can create and manage their own rides.
CREATE POLICY "Rides are viewable by authenticated users" 
ON public.rides FOR SELECT TO authenticated USING (true);

CREATE POLICY "Drivers can insert their own rides" 
ON public.rides FOR INSERT TO authenticated WITH CHECK (auth.uid() = driver_id);

CREATE POLICY "Drivers can update their own rides" 
ON public.rides FOR UPDATE TO authenticated USING (auth.uid() = driver_id);

CREATE POLICY "Drivers can delete their own rides" 
ON public.rides FOR DELETE TO authenticated USING (auth.uid() = driver_id);

-- Ride Requests
CREATE POLICY "Users can view related ride requests" 
ON public.ride_requests FOR SELECT TO authenticated 
USING (
    auth.uid() = passenger_id OR 
    auth.uid() IN (SELECT driver_id FROM public.rides WHERE id = ride_id)
);

CREATE POLICY "Passengers can insert ride requests" 
ON public.ride_requests FOR INSERT TO authenticated 
WITH CHECK (auth.uid() = passenger_id);

CREATE POLICY "Ride participants can update request" 
ON public.ride_requests FOR UPDATE TO authenticated 
USING (
    auth.uid() = passenger_id OR 
    auth.uid() IN (SELECT driver_id FROM public.rides WHERE id = ride_id)
);

CREATE POLICY "Passengers can delete their own requests"
ON public.ride_requests FOR DELETE TO authenticated
USING (auth.uid() = passenger_id);

-- Messages (Inbox): Users can only access messages they sent or received
CREATE POLICY "Users can view their own messages" 
ON public.messages FOR SELECT TO authenticated 
USING (auth.uid() = sender_id OR auth.uid() = receiver_id);

CREATE POLICY "Users can insert their own messages" 
ON public.messages FOR INSERT TO authenticated 
WITH CHECK (auth.uid() = sender_id);

CREATE POLICY "Receivers can update message (e.g., mark as read)" 
ON public.messages FOR UPDATE TO authenticated 
USING (auth.uid() = receiver_id);

CREATE POLICY "Senders can delete messages"
ON public.messages FOR DELETE TO authenticated
USING (auth.uid() = sender_id);
