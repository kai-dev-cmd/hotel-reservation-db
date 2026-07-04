-- HOTEL RESERVATION DATABASE
-- Schema


-- ROOM TYPES


CREATE TABLE room_types (
    room_type_id SERIAL PRIMARY KEY,

    name VARCHAR(50) NOT NULL UNIQUE,

    description TEXT,

    max_occupancy INTEGER NOT NULL,

    base_price NUMERIC(10,2) NOT NULL,

    CONSTRAINT room_types_max_occupancy_check
        CHECK (max_occupancy > 0),

    CONSTRAINT room_types_base_price_check
        CHECK (base_price >= 0)
);

-- ROOMS

CREATE TABLE rooms (
    room_id SERIAL PRIMARY KEY,

    room_number VARCHAR(10) NOT NULL UNIQUE,

    floor INTEGER NOT NULL,

    status VARCHAR(20) NOT NULL,

    room_type_id INTEGER NOT NULL,

    CONSTRAINT rooms_floor_check
        CHECK (floor > 0),

    CONSTRAINT rooms_status_check
        CHECK (
            status IN (
                'Available',
                'Occupied',
                'Cleaning',
                'Maintenance',
                'Reserved'
            )
        ),

    CONSTRAINT fk_rooms_room_type
        FOREIGN KEY (room_type_id)
        REFERENCES room_types(room_type_id)
);

-- GUESTS

CREATE TABLE guests (
    guest_id SERIAL PRIMARY KEY,

    first_name VARCHAR(50) NOT NULL,

    last_name VARCHAR(50) NOT NULL,

    email VARCHAR(100) UNIQUE,

    phone VARCHAR(30),

    nationality VARCHAR(50),

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- STAFF

CREATE TABLE staff (
    staff_id SERIAL PRIMARY KEY,

    first_name VARCHAR(50) NOT NULL,

    last_name VARCHAR(50) NOT NULL,

    role VARCHAR(50) NOT NULL,

    phone VARCHAR(30),

    email VARCHAR(100) UNIQUE,

    hire_date DATE NOT NULL
);

-- RESERVATIONS

CREATE TABLE reservations (
    reservation_id SERIAL PRIMARY KEY,

    guest_id INTEGER NOT NULL,

    room_id INTEGER NOT NULL,

    check_in DATE NOT NULL,

    check_out DATE NOT NULL,

    adults INTEGER NOT NULL,

    children INTEGER NOT NULL,

    reservation_status VARCHAR(20) NOT NULL,

    CONSTRAINT reservations_adults_check
        CHECK (adults >= 1),

    CONSTRAINT reservations_children_check
        CHECK (children >= 0),

    CONSTRAINT reservations_dates_check
        CHECK (check_out > check_in),

    CONSTRAINT reservations_status_check
        CHECK (
            reservation_status IN (
                'Booked',
                'Checked In',
                'Checked Out',
                'Cancelled',
                'No Show'
            )
        ),

    CONSTRAINT fk_reservations_guest
        FOREIGN KEY (guest_id)
        REFERENCES guests(guest_id),

    CONSTRAINT fk_reservations_room
        FOREIGN KEY (room_id)
        REFERENCES rooms(room_id)
);

-- PAYMENTS

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,

    reservation_id INTEGER NOT NULL,

    amount NUMERIC(10,2) NOT NULL,

    payment_date DATE NOT NULL,

    payment_method VARCHAR(30) NOT NULL,

    payment_status VARCHAR(20) NOT NULL,

    CONSTRAINT payments_amount_check
        CHECK (amount >= 0),

    CONSTRAINT payments_status_check
        CHECK (
            payment_status IN (
                'Pending',
                'Paid',
                'Refunded',
                'Cancelled'
            )
        ),

    CONSTRAINT fk_payments_reservation
        FOREIGN KEY (reservation_id)
        REFERENCES reservations(reservation_id)
);

-- HOUSEKEEPING

CREATE TABLE housekeeping (
    housekeeping_id SERIAL PRIMARY KEY,

    room_id INTEGER NOT NULL,

    staff_id INTEGER NOT NULL,

    cleaned_at TIMESTAMP NOT NULL,

    notes TEXT,

    CONSTRAINT fk_housekeeping_room
        FOREIGN KEY (room_id)
        REFERENCES rooms(room_id),

    CONSTRAINT fk_housekeeping_staff
        FOREIGN KEY (staff_id)
        REFERENCES staff(staff_id)
);