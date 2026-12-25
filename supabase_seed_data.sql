-- Corrected Seed Data for Rafigni MVP testing

-- 1. Insert sample profiles 
-- (Removing 'bio' as it's not in the schema, using 'scheduled' for status)
INSERT INTO public.profiles (id, name, avatar_url, rating, is_verified)
VALUES 
  ('7c9e66ab-2c1a-4c2b-8a3a-9f8a3b2a1a1a', 'Sofiane B.', 'https://i.pravatar.cc/150?img=11', 4.8, true),
  ('8d1f77bc-3d2b-5d3c-9b4b-0f9b4c3b2b2b', 'Ines K.', 'https://i.pravatar.cc/150?img=5', 4.9, true),
  ('9e2a88cd-4e3c-6e4d-0c5c-1a0c5d4c3c3c', 'Amine R.', 'https://i.pravatar.cc/150?img=12', 4.7, true)
ON CONFLICT (id) DO UPDATE SET 
  name = EXCLUDED.name, 
  avatar_url = EXCLUDED.avatar_url;

-- 2. Insert sample rides
INSERT INTO public.rides (driver_id, origin, destination, departure_time, price, available_seats, status, ride_type)
VALUES 
  ('7c9e66ab-2c1a-4c2b-8a3a-9f8a3b2a1a1a', 'Algiers - Hydra', 'Constantine - Centre', NOW() + INTERVAL '1 day', 1200, 4, 'scheduled', 'shared'),
  ('8d1f77bc-3d2b-5d3c-9b4b-0f9b4c3b2b2b', 'Algiers - Bab Ezzouar', 'Oran - Centre', NOW() + INTERVAL '2 days', 1500, 3, 'scheduled', 'private'),
  ('9e2a88cd-4e3c-6e4d-0c5c-1a0c5d4c3c3c', 'Algiers - Hydra', 'Tlemcen - Centre', NOW() + INTERVAL '3 days', 1800, 4, 'scheduled', 'luxury'),
  ('7c9e66ab-2c1a-4c2b-8a3a-9f8a3b2a1a1a', 'Algiers', 'Tizi Ouzou', NOW() - INTERVAL '1 day', 600, 0, 'completed', 'shared');

-- 3. Insert sample messages
-- (Example IDs from profiles above)
INSERT INTO public.messages (sender_id, receiver_id, content)
VALUES 
  ('7c9e66ab-2c1a-4c2b-8a3a-9f8a3b2a1a1a', '8d1f77bc-3d2b-5d3c-9b4b-0f9b4c3b2b2b', 'I will arrive at the meeting point in 10 minutes.'),
  ('8d1f77bc-3d2b-5d3c-9b4b-0f9b4c3b2b2b', '7c9e66ab-2c1a-4c2b-8a3a-9f8a3b2a1a1a', 'Great, see you there!');
