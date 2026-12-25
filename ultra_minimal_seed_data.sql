-- Ultra Minimal Seed Data
-- This version uses ONLY the most common columns.

-- 1. Insert/Update your profile
INSERT INTO public.profiles (id, name, avatar_url)
VALUES ('0731aa93-9df0-445f-b808-7b0c2fb7a94d', 'Me (Tester)', 'https://i.pravatar.cc/150?img=1')
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;

-- 2. Create a ride driven by YOU
-- (Using only origin, destination, departure_time, and available_seats)
INSERT INTO public.rides (driver_id, origin, destination, departure_time, available_seats)
VALUES ('0731aa93-9df0-445f-b808-7b0c2fb7a94d', 'Algiers Center', 'Constantine', NOW() + INTERVAL '1 day', 4);

-- 3. Create a completed ride
-- (Status 'completed' might fail if the enum isn't there, so we stick to defaults if possible)
INSERT INTO public.rides (driver_id, origin, destination, departure_time, available_seats)
VALUES ('0731aa93-9df0-445f-b808-7b0c2fb7a94d', 'Algiers Center', 'Oran', NOW() - INTERVAL '2 days', 0);
