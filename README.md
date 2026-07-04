# Hotel Reservation Database

A PostgreSQL database project that simulates the backend of a hotel reservation management system.

This project was built to practice relational database design, SQL queries, normalization, constraints, views, stored procedures, triggers, and indexing.

---

## Features

- Relational database design
- Primary & Foreign Keys
- CHECK, NOT NULL and UNIQUE constraints
- Sample seed data
- Business queries
- JOIN operations
- SQL Views
- Stored Procedures
- Triggers
- Indexes

---

## Technologies

- PostgreSQL
- SQL
- PL/pgSQL
- Git

---

## Database Tables

| Table | Description |
|--------|-------------|
| room_types | Hotel room categories |
| rooms | Individual hotel rooms |
| guests | Guest information |
| reservations | Room reservations |
| payments | Payment records |
| staff | Hotel staff |
| housekeeping | Housekeeping logs |

---

## Project Structure

```
hotel-reservation-db/

docs/
README.md

schema.sql
seed.sql
queries.sql
views.sql
procedures.sql
triggers.sql
indexes.sql
```

---

## Database Features

### Schema

Creates all tables with:

- Primary Keys
- Foreign Keys
- Constraints
- Relationships

---

### Seed Data

Populates the database with sample data including:

- Room Types
- Rooms

---

### Queries

Contains examples of:

- SELECT
- WHERE
- ORDER BY
- JOIN
- Filtering

---

### Views

Examples include:

- available_rooms
- occupied_rooms
- reservation_summary
- payment_summary
- housekeeping_schedule

---

### Stored Procedure

Example:

```
CALL change_room_status(1, 'Cleaning');
```

---

### Trigger

Automatically updates a room to **Available** whenever a reservation status changes to **Checked Out**.

---

### Indexes

Indexes included for:

- Room Status
- Guest Email
- Reservation Check-in Date

---

## How to Run

Create the database

```bash
createdb hotel_db
```

Connect

```bash
psql hotel_db
```

Create tables

```sql
\i schema.sql
```

Insert sample data

```sql
\i seed.sql
```

Load Views

```sql
\i views.sql
```

Load Stored Procedures

```sql
\i procedures.sql
```

Load Triggers

```sql
\i triggers.sql
```

Load Indexes

```sql
\i indexes.sql
```

---

## Example Queries

Show available rooms

```sql
SELECT *
FROM available_rooms;
```

Change a room status

```sql
CALL change_room_status(1, 'Cleaning');
```

---

## Learning Objectives

This project demonstrates understanding of:

- Database normalization
- Relational database design
- Primary & Foreign Keys
- SQL joins
- Views
- Stored Procedures
- Triggers
- Indexing
- Git version control

---

## Future Improvements

- Additional business reports
- More stored procedures
- More triggers
- Performance optimization
- Integration with a Python CLI application

---

## Related Project

This database is used by the companion project:

**Hotel Management CLI**

A Python command-line application that connects to this PostgreSQL database to manage hotel operations.