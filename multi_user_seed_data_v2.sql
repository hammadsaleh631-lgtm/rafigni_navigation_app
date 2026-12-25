-- Multi-User Seed Data for Rafigni (FULL VERSION with Auth bypass)
-- This script creates the users in auth.users first so labels in profiles work.

-- 1. Create dummy users in auth.users if they don't exist
-- We use a dummy email and a placeholder encrypted password
INSERT INTO auth.users (id, email, encrypted_password, email_confirmed_at, role, aud, last_sign_in_at, created_at, updated_at, raw_app_meta_data, raw_user_meta_data)
VALUES 
  ('d1111111-1111-1111-1111-111111111111', 'omar@example.com', 'dummy_hash', now(), 'authenticated', 'authenticated', now(), now(), now(), '{"provider":"email","providers":["email"]}', '{"name":"Omar B."}'),
  ('d2222222-2222-2222-2222-222222222222', 'sarah@example.com', 'dummy_hash', now(), 'authenticated', 'authenticated', now(), now(), now(), '{"provider":"email","providers":["email"]}', '{"name":"Sarah K."}')
ON CONFLICT (id) DO NOTHING;

-- 2. Insert Profiles
-- Ahmed (Main User) - Assuming already exists in auth.users via App Signup
INSERT INTO public.profiles (id, name, avatar_url, is_verified, rating)
VALUES ('b9a7be45-b974-4b1f-92d9-3fec313ed20a', 'Ahmed (You)', 'https://i.pravatar.cc/150?img=1', true, 5.0)
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;

-- Omar
INSERT INTO public.profiles (id, name, avatar_url, is_verified, rating)
VALUES ('d1111111-1111-1111-1111-111111111111', 'Omar B.', 'https://i.pravatar.cc/150?img=12', true, 4.8)
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;

-- Sarah
INSERT INTO public.profiles (id, name, avatar_url, is_verified, rating)
VALUES ('d2222222-2222-2222-2222-222222222222', 'Sarah K.', 'https://i.pravatar.cc/150?img=5', true, 4.9)
ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name;

-- 3. Insert Rides
INSERT INTO public.rides (driver_id, origin, destination, departure_time, price, available_seats, status, ride_type)
VALUES 
  ('d1111111-1111-1111-1111-111111111111', 'Algiers', 'Oran', NOW() + INTERVAL '1 day', 1500, 3, 'scheduled', 'shared'),
  ('d2222222-2222-2222-2222-222222222222', 'Algiers', 'Constantine', NOW() + INTERVAL '2 days', 1200, 4, 'scheduled', 'shared');

-- 4. Booking (You booked Omar's ride)
-- We use a subquery to find the ride_id we just created
INSERT INTO public.ride_requests (ride_id, passenger_id, status, seats_requested)
SELECT id, 'b9a7be45-b974-4b1f-92d9-3fec313ed20a', 'accepted', 1
FROM public.rides WHERE driver_id = 'd1111111-1111-1111-1111-111111111111' 
ORDER BY created_at DESC LIMIT 1
ON CONFLICT DO NOTHING;
