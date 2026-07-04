-- HOTEL RESERVATION DATABASE
-- Seed Data


-- ROOM TYPES

INSERT INTO room_types (
    name,
    description,
    max_occupancy,
    base_price
)
VALUES
(
    'Standard Queen',
    'Standard room with queen bed',
    2,
    120.00
),
(
    'Standard Twin',
    'Stanadrd room with two single beds',
    2,
    130.00
),
(
    'Deluxe',
    'Larger room with king bed',
    2,
    160.00
),
(
    'Family Double',
    'Large room with 2 double beds',
    4,
    230.00
),
(
    'Family Triple',
    'Large room with 1 queen and 1 single bed',
    5,
    190.00
);


-- ROOMS
-- room_type_id
-- 1 = Standard Queen
-- 2 = Standard Twin
-- 3 = Deluxe
-- 4 = Family Double
-- 5 = Family Triple

INSERT INTO rooms (
    room_number,
    floor,
    status,
    room_type_id
)
VALUES
('101',1,'Occupied',1),
('102',1,'Available',1),
('103',1,'Available',1),
('104',1,'Cleaning',1),
('105',1,'Available',1),
('106',1,'Occupied',2),
('107',1,'Available',2),
('108',1,'Reserved',3),
('109',1,'Maintenance',4),
('110',1,'Available',5),

('201',2,'Available',1),
('202',2,'Occupied',1),
('203',2,'Available',1),
('204',2,'Available',1),
('205',2,'Reserved',2),
('206',2,'Available',2),
('207',2,'Occupied',2),
('208',2,'Available',3),
('209',2,'Available',4),
('210',2,'Cleaning',3),

('301',3,'Available',1),
('302',3,'Available',1),
('303',3,'Occupied',1),
('304',3,'Available',1),
('305',3,'Available',2),
('306',3,'Reserved',2),
('307',3,'Available',2),
('308',3,'Occupied',3),
('309',3,'Available',4),
('310',3,'Available',2);