
-- (IC-1) Every Sailor is either Senior or Junior

CREATE OR REPLACE FUNCTION check_sailor_type()
RETURNS TRIGGER AS $$
BEGIN

    IF NOT EXISTS (SELECT 1 FROM senior WHERE email = NEW.email)
       AND NOT EXISTS (SELECT 1 FROM junior WHERE email = NEW.email) THEN
        RAISE EXCEPTION
          'IC-1 violation: Sailor (%) must be either Senior or Junior.',
          NEW.email;
    END IF;


    IF EXISTS (SELECT 1 FROM senior WHERE email = NEW.email)
       AND EXISTS (SELECT 1 FROM junior WHERE email = NEW.email) THEN
        RAISE EXCEPTION
          'IC-1 violation: Sailor (%) cannot be both Senior and Junior.',
          NEW.email;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE CONSTRAINT TRIGGER trg_check_sailor_type
AFTER INSERT OR UPDATE ON sailor
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW
EXECUTE FUNCTION check_sailor_type();




-- (IC-2) Trips for the same reservation must not overlap

CREATE OR REPLACE FUNCTION check_trip_overlap()
RETURNS TRIGGER AS $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM trip t
        WHERE t.reservation_start_date = NEW.reservation_start_date
          AND t.reservation_end_date   = NEW.reservation_end_date
          AND t.boat_country           = NEW.boat_country
          AND t.cni                    = NEW.cni

          AND t.takeoff < NEW.arrival
          AND t.arrival > NEW.takeoff

          AND (TG_OP = 'INSERT' OR t.takeoff <> OLD.takeoff)
    ) THEN
        RAISE EXCEPTION
          'IC-2 violation: Trips for the same reservation cannot overlap.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_check_trip_overlap
BEFORE INSERT OR UPDATE ON trip
FOR EACH ROW
EXECUTE FUNCTION check_trip_overlap();
