/* ------------------------------------------------------------
   View: trip_info
   Schema required:

   trip_info(
     country_iso_origin, country_name_origin,
     country_iso_dest,   country_name_dest,
     loc_name_origin,
     loc_name_dest,
     cni_boat,
     country_iso_boat,   country_name_boat,
     trip_start_date
   )
------------------------------------------------------------ */

CREATE OR REPLACE VIEW trip_info AS
SELECT
  co.iso_code  AS country_iso_origin,
  co.name      AS country_name_origin,

  cd.iso_code  AS country_iso_dest,
  cd.name      AS country_name_dest,

  lo.name      AS loc_name_origin,
  ld.name      AS loc_name_dest,

  b.cni        AS cni_boat,

  cb.iso_code  AS country_iso_boat,
  cb.name      AS country_name_boat,

  t.takeoff    AS trip_start_date
FROM trip t
JOIN location lo
  ON lo.latitude  = t.from_latitude
 AND lo.longitude = t.from_longitude
JOIN country co
  ON co.name = lo.country_name
JOIN location ld
  ON ld.latitude  = t.to_latitude
 AND ld.longitude = t.to_longitude
JOIN country cd
  ON cd.name = ld.country_name
JOIN boat b
  ON b.country = t.boat_country
 AND b.cni     = t.cni
JOIN country cb
  ON cb.name = b.country;
