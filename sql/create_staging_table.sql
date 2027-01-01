-- ----------------------------------------------------------------------
-- Create staging tables (dropped and recreated on each full load).
-- ----------------------------------------------------------------------

-- DROP TABLE IF EXISTS staging.rides_rejected;
DROP TABLE IF EXISTS staging.rides;

-- Clean, validated records
CREATE TABLE staging.rides (
    ride_id       INTEGER       PRIMARY KEY,
    driver_name   VARCHAR(100)  NOT NULL,
    pickup_city   VARCHAR(100)  NOT NULL,
    dropoff_city  VARCHAR(100)  NOT NULL,
    fare_amount   NUMERIC(10,2) NOT NULL,
    rating        NUMERIC(3,1),
    ride_status   VARCHAR(20)   NOT NULL,
    requested_at  TIMESTAMP     NOT NULL,
    ride_date     DATE          NOT NULL
);

