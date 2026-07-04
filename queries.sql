-- QUERIES 

-- ==========================================================

-- BASIC SELECTS

-- show all room types
SELECT * FROM room_types;

-- show all rooms
SELECT * FROM rooms;

-- show all guests
SELECT * FROM guests;

-- show all reservations
SELECT * FROM reservations;

-- show all payments
SELECT * FROM payments;

-- ==========================================================

-- FILTERED SELECTS

-- show all available rooms
SELECT * FROM rooms WHERE status = 'Available';

-- show all occupied rooms
SELECT * FROM roooms WHERE status = 'Occupied';

-- query 8: show all rooms under maintenance
SELECT * FROM rooms WHERE status = 'Maintenance';

-- ==========================================================

-- JOINS

-- JOIN 1
-- show every room with its room type
SELECT
    rooms.room_number,
    rooms.floor,
    rooms.status,
    room_types.name AS room_type
FROM rooms
JOIN room_types
ON rooms.room_type_id = room_types.room_type_id;

-- JOIN 2
-- Available Rooms with Room Type

SELECT
    r.room_number,
    r.floor,
    rt.name AS room_type,
    rt.base_price,
    r.status
FROM rooms r
JOIN room_types rt
ON r.room_type_id = rt.room_type_id
WHERE r.status = 'Available'
ORDER BY r.room_number;

-- JOIN 3
-- Reservation Summary

SELECT
    g.first_name,
    g.last_name,
    rsv.check_in,
    rsv.check_out,
    rsv.reservation_status
FROM reservations rsv
JOIN guests g
ON rsv.guest_id = g.guest_id
ORDER BY rsv.check_in;

-- JOIN 4
-- Reservation with Assigned Room

SELECT
    g.first_name,
    g.last_name,
    rm.room_number,
    rsv.check_in,
    rsv.check_out,
    rsv.reservation_status
FROM reservations rsv
JOIN guests g
ON rsv.guest_id = g.guest_id
JOIN rooms rm
ON rsv.room_id = rm.room_id
ORDER BY rm.room_number;

-- JOIN 5
-- Reservation with Room Type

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
ON rm.room_type_id = rt.room_type_id
ORDER BY rsv.check_in;

-- JOIN 6
-- Payment Summary

SELECT
    g.first_name,
    g.last_name,
    p.amount,
    p.payment_method,
    p.payment_status,
    p.payment_date
FROM payments p
JOIN reservations rsv
ON p.reservation_id = rsv.reservation_id
JOIN guests g
ON rsv.guest_id = g.guest_id
ORDER BY p.payment_date DESC;