-- VIEWS

-- VIEW 1
-- create a view that shows all available rooms with their room type and base price
CREATE VIEW available_rooms AS
SELECT
    r.room_number,
    r.floor,
    rt.name AS room_type,
    rt.base_price
FROM rooms r
JOIN room_types rt
ON r.room_type_id = rt.room_type_id
WHERE r.status = 'Available';

-- VIEW 2
-- create a view that shows all occupied rooms with their room type and floor

CREATE VIEW occupied_rooms AS
SELECT
    r.room_number,
    rt.name AS room_type,
    r.floor
FROM rooms r
JOIN room_types rt
ON r.room_type_id = rt.room_type_id
WHERE r.status='Occupied';

-- VIEW 3
-- create a view that shows all reservations with guest name, room number, room type, check

CREATE VIEW reservation_summary AS
SELECT
    g.first_name,
    g.last_name,
    rm.room_number,
    rt.name AS room_type,
    rsv.check_in,
    rsv.check_out,
    rsv.reservation_status
FROM reservations rsv
JOIN guests g
ON rsv.guest_id = g.guest_id
JOIN rooms rm
ON rsv.room_id = rm.room_id
JOIN room_types rt
ON rm.room_type_id = rt.room_type_id;

-- VIEW 4
-- create a view that shows all payments with guest name, reservation dates, and payment details

CREATE VIEW reservation_summary AS
SELECT
    g.first_name,
    g.last_name,
    rm.room_number,
    rt.name AS room_type,
    rsv.check_in,
    rsv.check_out,
    rsv.reservation_status
FROM reservations rsv
JOIN guests g
ON rsv.guest_id = g.guest_id
JOIN rooms rm
ON rsv.room_id = rm.room_id
JOIN room_types rt
ON rm.room_type_id = rt.room_type_id;

-- VIEW 5
-- create a view that shows all housekeeping records with room number, staff name, and cleaning date

CREATE VIEW housekeeping_schedule AS
SELECT
    rm.room_number,
    s.first_name,
    s.last_name,
    h.cleaned_at,
    h.notes
FROM housekeeping h
JOIN rooms rm
ON h.room_id = rm.room_id
JOIN staff s
ON h.staff_id = s.staff_id;