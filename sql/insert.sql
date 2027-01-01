-- ----------------------------------------------------------------------
-- INSERT: Load CSV rows into raw.rides.
-- This file is READ by Python (load_to_raw in src/load.py).
-- Python fills in the VALUES placeholder with the actual data rows
-- using psycopg2's execute_values.
-- Do NOT run this file directly in pgAdmin.
-- ----------------------------------------------------------------------

INSERT INTO raw.rides (
    ride_id,
    driver_name,
    pickup_city,
    dropoff_city,
    fare_amount,
    rating,
    ride_status,
    requested_at
)
VALUES %s
