
BEGIN;
SET search_path TO public;

-- 1) COUNTRY
INSERT INTO country(iso_code, flag, name) VALUES
('PRT', 'flag_pt', 'Portugal'),
('ESP', 'flag_es', 'Spain'),
('FRA', 'flag_fr', 'France');

-- 2) LOCATIONS
INSERT INTO location(latitude, longitude, name, country_name) VALUES
(38.722300, -9.139300, 'Lisbon Marina', 'Portugal'),
(41.149610, -8.610990, 'Porto Dock', 'Portugal'),
(37.017952, -7.935128, 'Faro Pier', 'Portugal'),

(40.416775, -3.703790, 'Madrid Lake', 'Spain'),
(48.856613,  2.352222, 'Paris Seine', 'France');

-- 3) BOAT CLASS
INSERT INTO boat_class(name, max_length) VALUES
('A', 10.00),
('B', 20.00),
('C', 30.00);

-- 4) SAILORS
INSERT INTO sailor(firstname, surname, email) VALUES
('Ana',   'Silva',   'ana@ex.com'),
('Bruno', 'Costa',   'bruno@ex.com'),
('Carla', 'Santos',  'carla@ex.com'),
('Diogo', 'Pereira', 'diogo@ex.com'),
('Eva',   'Moreira', 'eva@ex.com');

-- 5) JUNIOR / SENIOR
INSERT INTO senior(email) VALUES
('ana@ex.com'),
('bruno@ex.com'),
('eva@ex.com');


INSERT INTO junior(email) VALUES
('carla@ex.com'),
('diogo@ex.com');

-- 6) SAILING CERTIFICATES + VALID_FOR
INSERT INTO sailing_certificate(issue_date, expiry_date, sailor, boat_class) VALUES
('2024-01-01 00:00:00', '2028-01-01 00:00:00', 'ana@ex.com',   'B'),
('2024-02-01 00:00:00', '2028-02-01 00:00:00', 'ana@ex.com',   'C'), -- Ana has 2 certs

('2024-03-01 00:00:00', '2028-03-01 00:00:00', 'bruno@ex.com', 'A'),
('2024-04-01 00:00:00', '2028-04-01 00:00:00', 'bruno@ex.com', 'B'), -- Bruno has 2 certs

('2024-05-01 00:00:00', '2028-05-01 00:00:00', 'carla@ex.com', 'A'),
('2024-06-01 00:00:00', '2028-06-01 00:00:00', 'diogo@ex.com', 'A'),
('2024-07-01 00:00:00', '2028-07-01 00:00:00', 'eva@ex.com',   'C');

INSERT INTO valid_for(country_name, max_length, sailor, issue_date) VALUES
('Portugal', 20.00, 'ana@ex.com',   '2024-01-01 00:00:00'),
('Spain',    20.00, 'ana@ex.com',   '2024-01-01 00:00:00'),
('France',   20.00, 'ana@ex.com',   '2024-01-01 00:00:00'),
('Portugal', 30.00, 'ana@ex.com',   '2024-02-01 00:00:00'),
('Spain',    30.00, 'ana@ex.com',   '2024-02-01 00:00:00'),

('Portugal', 10.00, 'bruno@ex.com', '2024-03-01 00:00:00'),
('Spain',    10.00, 'bruno@ex.com', '2024-03-01 00:00:00'),
('Portugal', 20.00, 'bruno@ex.com', '2024-04-01 00:00:00'),
('France',   20.00, 'bruno@ex.com', '2024-04-01 00:00:00'),

('Portugal', 10.00, 'carla@ex.com', '2024-05-01 00:00:00'),
('Portugal', 10.00, 'diogo@ex.com', '2024-06-01 00:00:00'),
('Portugal', 30.00, 'eva@ex.com',   '2024-07-01 00:00:00'),
('Spain',    30.00, 'eva@ex.com',   '2024-07-01 00:00:00'),
('France',   30.00, 'eva@ex.com',   '2024-07-01 00:00:00');

-- 7) BOATS
INSERT INTO boat(country, year, cni, name, length, boat_class) VALUES
('Portugal', 2019, 'PT-AAA-001', 'Lusitano',  9.50, 'A'),
('Portugal', 2020, 'PT-AAA-002', 'Tagus',    15.00, 'B'),
('Portugal', 2021, 'PT-AAA-003', 'Douro',    25.00, 'C'),

('Spain',    2018, 'ES-BBB-001', 'Iberia',   12.00, 'B'),
('France',   2017, 'FR-CCC-001', 'Seine',     8.00, 'A');

-- 8) DATE_INTERVAL
INSERT INTO date_interval(start_date, end_date) VALUES
('2026-01-01', '2026-01-10'),
('2026-02-01', '2026-02-15'),
('2026-03-01', '2026-03-20');

-- 9) RESERVATIONS
INSERT INTO reservation(start_date, end_date, country, cni, responsible) VALUES
('2026-01-01', '2026-01-10', 'Portugal', 'PT-AAA-001', 'ana@ex.com'),
('2026-02-01', '2026-02-15', 'Portugal', 'PT-AAA-002', 'bruno@ex.com'),
('2026-03-01', '2026-03-20', 'Spain',    'ES-BBB-001', 'eva@ex.com');

-- 10) AUTHORISED sailors for reservations
INSERT INTO authorised(start_date, end_date, boat_country, cni, sailor) VALUES
-- Reservation 1 (Portugal PT-AAA-001)
('2026-01-01', '2026-01-10', 'Portugal', 'PT-AAA-001', 'ana@ex.com'),    -- responsible + authorised
('2026-01-01', '2026-01-10', 'Portugal', 'PT-AAA-001', 'carla@ex.com'),  -- authorised
('2026-01-01', '2026-01-10', 'Portugal', 'PT-AAA-001', 'diogo@ex.com'),  -- authorised

-- Reservation 2 (Portugal PT-AAA-002)
('2026-02-01', '2026-02-15', 'Portugal', 'PT-AAA-002', 'bruno@ex.com'),  -- responsible + authorised
('2026-02-01', '2026-02-15', 'Portugal', 'PT-AAA-002', 'ana@ex.com'),    -- authorised
('2026-02-01', '2026-02-15', 'Portugal', 'PT-AAA-002', 'eva@ex.com'),    -- authorised

-- Reservation 3 (Spain ES-BBB-001)
('2026-03-01', '2026-03-20', 'Spain',    'ES-BBB-001', 'eva@ex.com'),    -- responsible + authorised
('2026-03-01', '2026-03-20', 'Spain',    'ES-BBB-001', 'bruno@ex.com');  -- authorised

-- 11) TRIPS
-- Reservation 1 trips (Portugal PT-AAA-001) (Ana skipper twice, Bruno once)
INSERT INTO trip(
  takeoff, arrival, insurance,
  from_latitude, from_longitude, to_latitude, to_longitude,
  skipper, reservation_start_date, reservation_end_date, boat_country, cni
) VALUES
('2026-01-01', '2026-01-02', 'ins-1',
 38.722300, -9.139300, 41.149610, -8.610990,
 'ana@ex.com', '2026-01-01', '2026-01-10', 'Portugal', 'PT-AAA-001'),

('2026-01-03', '2026-01-05', 'ins-1',
 41.149610, -8.610990, 37.017952, -7.935128,
 'ana@ex.com', '2026-01-01', '2026-01-10', 'Portugal', 'PT-AAA-001'),

('2026-01-06', '2026-01-07', 'ins-1',
 37.017952, -7.935128, 38.722300, -9.139300,
 'bruno@ex.com', '2026-01-01', '2026-01-10', 'Portugal', 'PT-AAA-001');

-- Reservation 2 trips (Portugal PT-AAA-002) (Ana skipper once, Bruno once)
INSERT INTO trip(
  takeoff, arrival, insurance,
  from_latitude, from_longitude, to_latitude, to_longitude,
  skipper, reservation_start_date, reservation_end_date, boat_country, cni
) VALUES
('2026-02-01', '2026-02-07', 'ins-2',
 38.722300, -9.139300, 40.416775, -3.703790,
 'ana@ex.com', '2026-02-01', '2026-02-15', 'Portugal', 'PT-AAA-002'),

('2026-02-08', '2026-02-14', 'ins-2',
 40.416775, -3.703790, 48.856613,  2.352222,
 'bruno@ex.com', '2026-02-01', '2026-02-15', 'Portugal', 'PT-AAA-002');

-- Reservation 3 trips (Spain ES-BBB-001) (Eva skipper once)
INSERT INTO trip(
  takeoff, arrival, insurance,
  from_latitude, from_longitude, to_latitude, to_longitude,
  skipper, reservation_start_date, reservation_end_date, boat_country, cni
) VALUES
('2026-03-01', '2026-03-10', 'ins-3',
 40.416775, -3.703790, 38.722300, -9.139300,
 'eva@ex.com', '2026-03-01', '2026-03-20', 'Spain', 'ES-BBB-001');

COMMIT;
