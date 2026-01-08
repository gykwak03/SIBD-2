
/* Q1. Which country has more boats registered than any other? */
SELECT b.country
FROM boat b
GROUP BY b.country
HAVING COUNT(*) >= ALL (
  SELECT COUNT(*)
  FROM boat b2
  GROUP BY b2.country
);


/* Q2. List all the sailors that have at least two certificates. */
SELECT s.email, s.firstname, s.surname
FROM sailor s
JOIN sailing_certificate sc
  ON sc.sailor = s.email
GROUP BY s.email, s.firstname, s.surname
HAVING COUNT(*) >= 2;


/* Q3. Who are the sailors that have sailed to every location in 'Portugal'?*/
SELECT sa.email, sa.firstname, sa.surname
FROM sailor sa
WHERE NOT EXISTS (
  SELECT 1
  FROM location lp
  WHERE lp.country_name = 'Portugal'
    AND NOT EXISTS (
      SELECT 1
      FROM trip t
      WHERE t.skipper = sa.email
        AND (
          (t.from_latitude  = lp.latitude AND t.from_longitude = lp.longitude) OR
          (t.to_latitude    = lp.latitude AND t.to_longitude   = lp.longitude)
        )
    )
);


/* Q4. List the sailors with the most skipped trips.
   ("skipped" = "skipper" in the schema: trip.skipper)
*/
SELECT s.email, s.firstname, s.surname
FROM sailor s
JOIN trip t
  ON t.skipper = s.email
GROUP BY s.email, s.firstname, s.surname
HAVING COUNT(*) >= ALL (
  SELECT COUNT(*)
  FROM trip t2
  GROUP BY t2.skipper
);


/* Q5. List the sailors with the longest duration of trips (sum of trip durations)*/
WITH per_reservation AS (
  SELECT
    t.reservation_start_date,
    t.reservation_end_date,
    t.boat_country,
    t.cni,
    t.skipper,
    SUM(EXTRACT(DAY FROM (t.arrival - t.takeoff))) AS total_duration_days
  FROM trip t
  GROUP BY
    t.reservation_start_date,
    t.reservation_end_date,
    t.boat_country,
    t.cni,
    t.skipper
)
SELECT
  s.email,
  s.firstname,
  s.surname,
  pr.total_duration_days
FROM per_reservation pr
JOIN sailor s
  ON s.email = pr.skipper
WHERE pr.total_duration_days >= ALL (
  SELECT pr2.total_duration_days
  FROM per_reservation pr2
);
