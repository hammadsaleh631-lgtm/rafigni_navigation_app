-- ==============================================================================
-- Rafigni Production Security Refinement
-- ==============================================================================

-- 1. ADD MISSING FIELDS
ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS gender TEXT;
ALTER TABLE public.rides ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE public.rides ADD COLUMN IF NOT EXISTS car_model TEXT;

-- 2. REFINE RLS FOR RIDE REQUESTS
-- Drop the existing over-permissive policy
DROP POLICY IF EXISTS "authenticated_select_requests" ON public.ride_requests;

-- Policy: Passengers can see their own requests
CREATE POLICY "passengers_select_own_requests" 
ON public.ride_requests FOR SELECT 
TO authenticated 
USING (auth.uid() = passenger_id);

-- Policy: Drivers can see requests for their own rides
CREATE POLICY "drivers_select_requests_for_own_rides" 
ON public.ride_requests FOR SELECT 
TO authenticated 
USING (
    EXISTS (
        SELECT 1 FROM public.rides 
        WHERE rides.id = ride_requests.ride_id 
        AND rides.driver_id = auth.uid()
    )
);

-- 3. REFINE RLS FOR PROFILES (Optional: Hide sensitive fields if any were added)
-- Current policy is: SELECT TO authenticated USING (true). 
-- This is acceptable for a social app but keep an eye on privacy.

-- 4. ATOMIC BOOKING FUNCTION (RPC)
-- This prevents overbooking by checking seat availability before inserting.
CREATE OR REPLACE FUNCTION public.book_ride_atomic(p_ride_id UUID, p_seats INTEGER)
RETURNS void AS $$
DECLARE
    v_available_seats INTEGER;
BEGIN
    -- 1. Lock the ride row for update to prevent concurrent changes
    SELECT available_seats INTO v_available_seats
    FROM public.rides
    WHERE id = p_ride_id
    FOR UPDATE;

    -- 2. Check if enough seats are available
    IF v_available_seats < p_seats THEN
        RAISE EXCEPTION 'Not enough seats available';
    END IF;

    -- 3. Insert the ride request
    INSERT INTO public.ride_requests (ride_id, passenger_id, seats_requested, status)
    VALUES (p_ride_id, auth.uid(), p_seats, 'pending');

    -- Note: available_seats should be decremented only when the driver ACCEPTS the request,
    -- or immediately if it's "Instant Booking". For now, we just insert the request.
    -- If we wanted instant booking:
    -- UPDATE public.rides SET available_seats = available_seats - p_seats WHERE id = p_ride_id;

END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
