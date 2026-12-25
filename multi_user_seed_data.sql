-- Multi-User Seed Data for Rafigni
-- Target User ID: b9a7be45-b974-4b1f-92d9-3fec313ed20a

-- 1. CLEAN UP existing test data for these specific IDs to avoid conflicts
DELETE FROM public.profiles WHERE id IN ('b9a7be45-b974-4b1f-92d9-3fec313ed20a', 'd1111111-1111-1111-1111-111111111111', 'd2222222-2222-2222-2222-222222222222');

-- 2. Insert Profiles
-- For the main user (You)
INSERT INTO public.profiles (id, name, avatar_url, is_verified, rating)
VALUES ('b9a7be45-b974-4b1f-92d9-3fec313ed20a', 'Ahmed (You)', 'https://i.pravatar.cc/150?img=1', true, 5.0);

-- Driver 1: Omar
INSERT INTO public.profiles (id, name, avatar_url, is_verified, rating)
VALUES ('d1111111-1111-1111-1111-111111111111', 'Omar B.', 'https://i.pravatar.cc/150?img=12', true, 4.8);

-- Driver 2: Sarah
INSERT INTO public.profiles (id, name, avatar_url, is_verified, rating)
VALUES ('d2222222-2222-2222-2222-222222222222', 'Sarah K.', 'https://i.pravatar.cc/150?img=5', true, 4.9);

-- 3. Insert Rides
-- Ride by Omar
INSERT INTO public.rides (driver_id, origin, destination, departure_time, price, available_seats, status, ride_type)
VALUES ('d1111111-1111-1111-1111-111111111111', 'Algiers', 'Oran', NOW() + INTERVAL '1 day', 1500, 3, 'scheduled', 'shared');

-- Ride by Sarah
INSERT INTO public.rides (driver_id, origin, destination, departure_time, price, available_seats, status, ride_type)
VALUES ('d2222222-2222-2222-2222-222222222222', 'Algiers', 'Constantine', NOW() + INTERVAL '2 days', 1200, 4, 'scheduled', 'shared');

-- 4. Insert a Booking (You booked Omar's ride)
INSERT INTO public.ride_requests (ride_id, passenger_id, status, seats_requested)
SELECT id, 'b9a7be45-b974-4b1f-92d9-3fec313ed20a', 'accepted', 1
FROM public.rides WHERE driver_id = 'd1111111-1111-1111-1111-111111111111' LIMIT 1;

-- 5. Insert Messages for interaction
INSERT INTO public.messages (sender_id, receiver_id, content)
VALUES 
  ('d1111111-1111-1111-1111-111111111111', 'b9a7be45-b974-4b1f-92d9-3fec313ed20a', 'Hello Ahmed! I will pick you up at the central station tomorrow.'),
  ('b9a7be45-b974-4b1f-92d9-3fec313ed20a', 'd1111111-1111-1111-1111-111111111111', 'Perfect! See you then.');
