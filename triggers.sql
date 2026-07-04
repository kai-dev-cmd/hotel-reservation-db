-- TRIGGER

CREATE OR REPLACE FUNCTION update_room_status()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF NEW.reservation_status = 'Checked Out' THEN

        UPDATE rooms
        SET status = 'Available'
        WHERE room_id = NEW.room_id;

    END IF;

    RETURN NEW;

END;
$$;

CREATE TRIGGER reservation_checkout_trigger

AFTER UPDATE OF reservation_status
ON reservations

FOR EACH ROW

EXECUTE FUNCTION update_room_status();