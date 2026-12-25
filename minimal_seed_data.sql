-- "Minimal" Seed Data for Rafigni MVP testing
-- Safe to use even if some extra columns are missing.

-- 1. Insert sample profiles 
-- (Using only the most basic columns)
INSERT INTO public.profiles (id, name, avatar_url)
VALUES 
  ('7c9e66ab-2c1a-4c2b-8a3a-9f8a3b2a1a1a', 'Sofiane B.', 'https://i.pravatar.cc/150?img=11'),
  ('8d1f77bc-3d2b-5d3c-9b4b-0f9b4c3b2b2b', 'Ines K.', 'https://i.pravatar.cc/150?img=5'),
  ('9e2a88cd-4e3c-6e4d-0c5c-1a0c5d4c3c3c', 'Amine R.', 'https://i.pravatar.cc/150?img=12')
ON CONFLICT (id) DO UPDATE SET 
  name = EXCLUDED.name, 
  avatar_url = EXCLUDED.avatar_url;

-- 2. Insert sample rides
-- (Using required columns only)
INSERT INTO public.rides (driver_id, origin, destination, departure_time, available_seats)
VALUES 
  ('7c9e66ab-2c1a-4c2b-8a3a-9f8a3b2a1a1a', 'Algiers - Hydra', 'Constantine - Centre', NOW() + INTERVAL '1 day', 4),
  ('8d1f77bc-3d2b-5d3c-9b4b-0f9b4c3b2b2b', 'Algiers - Bab Ezzouar', 'Oran - Centre', NOW() + INTERVAL '2 days', 3),
  ('9e2a88cd-4e3c-6e4d-0c5c-1a0c5d4c3c3c', 'Algiers - Hydra', 'Tlemcen - Centre', NOW() + INTERVAL '3 days', 4);

-- 3. Insert sample messages
INSERT INTO public.messages (sender_id, receiver_id, content)
VALUES 
  ('7c9e66ab-2c1a-4c2b-8a3a-9f8a3b2a1a1a', '8d1f77bc-3d2b-5d3c-9b4b-0f9b4c3b2b2b', 'Hello, I will be ready at 8:00 AM.');
