-- Procedure: Change Room Status

CREATE OR REPLACE PROCEDURE change_room_status(
    p_room_id INTEGER,
    p_new_status VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN

    UPDATE rooms
    SET status = p_new_status
    WHERE room_id = p_room_id;

END;
$$;