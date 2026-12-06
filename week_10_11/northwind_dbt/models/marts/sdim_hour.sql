SELECT h AS hour_id, h AS hour_24, ((h + 11) % 12) + 1 AS hour_12
FROM generate_series(0,23) AS h
