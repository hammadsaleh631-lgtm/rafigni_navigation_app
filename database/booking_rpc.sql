-- ==============================================================================
-- Rafigni Atomic Booking RPC
-- ==============================================================================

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

    -- Note: In this version, we don't decrement seats until the driver accepts.
    -- If we wanted "Instant Booking", we would update the rides table here.

END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
