-- Step 1: Load deduplicated, cleaned records into staging.rides
INSERT INTO staging.rides (
    ride_id,
    driver_name,
    pickup_city,
    dropoff_city,
    fare_amount,
    rating,
    ride_status,
    requested_at,
    ride_date
)
SELECT DISTINCT ON (ride_id)
    ride_id,
    COALESCE(NULLIF(TRIM(driver_name), ''), 'Unknown') AS driver_name,
    INITCAP(TRIM(pickup_city))                        AS pickup_city,
    INITCAP(TRIM(dropoff_city))                       AS dropoff_city,
    fare_amount,
    rating,
    LOWER(TRIM(ride_status))                          AS ride_status,
    requested_at,
    requested_at::DATE                                AS ride_date
FROM raw.rides
WHERE ride_id IS NOT NULL
  AND fare_amount >= 0
  AND (rating IS NULL OR rating BETWEEN 1 AND 5)
  AND LOWER(TRIM(ride_status)) IN ('completed', 'cancelled')
  AND requested_at IS NOT NULL
ORDER BY ride_id, requested_at DESC;
