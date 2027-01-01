-- Drop and recreate raw.rides on every run
DROP TABLE IF EXISTS raw.rides;

CREATE TABLE raw.rides (
    ride_id       INTEGER,
    driver_name   TEXT,
    pickup_city   TEXT,
    dropoff_city  TEXT,
    fare_amount   NUMERIC,
    rating        NUMERIC,
    ride_status   TEXT,
    requested_at  TIMESTAMP
);
