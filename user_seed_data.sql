-- Final Seed Data for Rafigni MVP testing
-- IMPORTANT: Replace 'YOUR_USER_ID_HERE' with your actual UUID from Supabase Auth Dashboard.

-- 1. Use your own ID for the first profile so you can see YOUR rides.
-- Find your ID in: Supabase Dashboard -> Authentication -> Users
DO $$
DECLARE
    my_user_id UUID := '0731aa93-9df0-445f-b808-7b0c2fb7a94d'; -- <--- REPLACE THIS
BEGIN
    -- Only proceed if the user replaced the placeholder
    IF my_user_id = '0731aa93-9df0-445f-b808-7b0c2fb7a94d'::UUID THEN
        RAISE NOTICE 'Please replace YOUR_USER_ID_HERE with your real UUID from Auth dashboard.';
    ELSE
        -- Insert/Update your own profile
        INSERT INTO public.profiles (id, name, avatar_url, is_verified, rating)
        VALUES (my_user_id, 'Me (Tester)', 'https://i.pravatar.cc/150?img=1', true, 5.0)
        ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name, rating = EXCLUDED.rating;

        -- Create a ride driven by YOU
        INSERT INTO public.rides (driver_id, origin, destination, departure_time, available_seats, status, ride_type)
        VALUES (my_user_id, 'Algiers Center', 'Constantine', NOW() + INTERVAL '1 day', 4, 'scheduled', 'shared');
    END IF;
END $$;

-- 2. Create some other dummy rides (Note: These might still fail if driver_id doesn't exist in auth.users)
-- To be safe, we only insert rides for EXISTING users or skip if you haven't created other users yet.
-- Suggestion: Sign up with 2 different emails in the app, then use their IDs here.
