-- ==============================================================================
-- Rafigni Driver Locations Table
-- ==============================================================================

-- Create the table
CREATE TABLE IF NOT EXISTS public.driver_locations (
    driver_id UUID REFERENCES public.profiles(id) PRIMARY KEY,
    latitude DOUBLE PRECISION NOT NULL,
    longitude DOUBLE PRECISION NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable RLS
ALTER TABLE public.driver_locations ENABLE ROW LEVEL SECURITY;

-- Policies
-- 1. Everyone can read driver locations (to see cars on map)
CREATE POLICY "Anyone can view driver locations" ON public.driver_locations
    FOR SELECT USING (true);

-- 2. Drivers can only update their own location
CREATE POLICY "Drivers can update their own location" ON public.driver_locations
    FOR ALL USING (auth.uid() = driver_id);

-- Enable Realtime
-- Check if the publication exists first (standard in Supabase)
-- Note: You might need to add it to the 'supabase_realtime' publication via Dashboard
-- but this SQL is for reference.
ALTER BITMAP INDEX IF EXISTS driver_locations_realtime_idx ON public.driver_locations; -- N/A
ALTER TABLE public.driver_locations REPLICA IDENTITY FULL;

-- Add to publication if it exists
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_publication WHERE pubname = 'supabase_realtime') THEN
    ALTER PUBLICATION supabase_realtime ADD TABLE driver_locations;
  END IF;
END $$;
