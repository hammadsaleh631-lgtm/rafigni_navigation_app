-- Corrected Simple Seed Data
-- Just run this once in SQL Editor.

-- 1. Insert/Update your profile
INSERT INTO public.profiles (id, name, avatar_url, is_verified, rating)
VALUES ('0731aa93-9df0-445f-b808-7b0c2fb7a94d', 'Me (Tester)', 'https://i.pravatar.cc/150?img=1', true, 5.0)
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;

-- 2. Create a ride driven by YOU
INSERT INTO public.rides (driver_id, origin, destination, departure_time, available_seats, status, ride_type)
VALUES ('0731aa93-9df0-445f-b808-7b0c2fb7a94d', 'Algiers Center', 'Constantine', NOW() + INTERVAL '1 day', 4, 'scheduled', 'shared');

-- 3. Create a completed ride
INSERT INTO public.rides (driver_id, origin, destination, departure_time, available_seats, status, ride_type)
VALUES ('0731aa93-9df0-445f-b808-7b0c2fb7a94d', 'Algiers Center', 'Oran', NOW() - INTERVAL '2 days', 0, 'completed', 'shared');
