-- INDEXES

-- Search rooms by status
CREATE INDEX idx_rooms_status
ON rooms(status);

-- Search reservations by check-in date
CREATE INDEX idx_reservations_check_in
ON reservations(check_in);

-- Search guests by email
CREATE INDEX idx_guests_email
ON guests(email);