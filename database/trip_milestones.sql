-- ==============================================================================
-- Rafigni Trip Milestones
-- ==============================================================================

-- 1. Add checkpoints column (Array of JSON) and current_checkpoint_index to rides table
ALTER TABLE public.rides 
ADD COLUMN IF NOT EXISTS checkpoints JSONB DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS current_checkpoint_index INTEGER DEFAULT -1;

-- 2. Add validation to Ensure the index doesn't exceed checkpoints length
-- (This can be enforced via application logic but here is a trigger if needed)

-- 3. Example structure of a checkpoint:
-- { "name": "Algiers Central", "latitude": 36.7538, "longitude": 3.0588, "reached": true }

-- Note: We are pivoting away from driver_locations table to save resources.
-- The driver_locations table can be deleted or kept for future telemetry.
