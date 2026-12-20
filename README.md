## Project Overview

EventHive is a PostgreSQL-based event booking database system designed to manage users, events, and ticket bookings.

The database supports event organizers, attendees, ticket reservations, booking cancellations, and event sales reporting.

The main goal of this project is to design a relational database with appropriate constraints, relationships, and SQL queries while maintaining data integrity and consistency.

## Design Considerations

The database was designed with the following considerations:

- **Data Integrity:** Primary keys, foreign keys, NOT NULL, UNIQUE, and CHECK constraints are used to maintain valid data.
- **Relationship Management:** Foreign keys establish relationships between users, events, and bookings.
- **Seat Availability:** Available seats must remain between zero and the total event capacity.
- **Booking Management:** Each booking must reserve at least one ticket and can have either confirmed or cancelled status.
- **Price Consistency:** The booking total is stored at the time of booking so that future event price changes do not affect previous bookings.
- **Booking History:** Cancelled bookings are retained for historical records.
- **Timestamps:** `created_at` and `updated_at` track record creation and modification.

## Database Tables and Attributes

### 1. Users

Stores information about attendees and event organizers.

| Attribute | Description |
|---|---|
| id (PK) | Unique user identifier |
| name | User's full name |
| email | Unique email address |
| password | Hashed password |
| role | attendee or organizer |
| created_at | Record creation timestamp |
| updated_at | Last modification timestamp |

### 2. Events

Stores information about events organized by users.

| Attribute | Description |
|---|---|
| id (PK) | Unique event identifier |
| title | Event title |
| description | Event description |
| category | Event category |
| date | Event date and time |
| location | Event location |
| total_seats | Total event capacity |
| available_seats | Currently available seats |
| price | Price per ticket |
| organizer_id (FK) | References users.id |
| created_at | Record creation timestamp |
| updated_at | Last modification timestamp |

### 3. Bookings

Stores ticket booking information for attendees.

| Attribute | Description |
|---|---|
| id (PK) | Unique booking identifier |
| event_id (FK) | References events.id |
| attendee_id (FK) | References users.id |
| tickets_booked | Number of tickets booked |
| total_price | Total booking amount |
| status | confirmed or cancelled |
| created_at | Record creation timestamp |
| updated_at | Last modification timestamp |

## Table Relationships

The database contains three main relationships:

### 1. Users and Events (Organizer Relationship)

- One user can organize multiple events.
- Each event belongs to exactly one organizer.
- Relationship: **1:N (Users to Events)**.
- Foreign Key: `events.organizer_id` references `users.id`.

### 2. Users and Bookings

- One user can make multiple bookings.
- Each booking belongs to exactly one user.
- Relationship: **1:N (Users to Bookings)**.
- Foreign Key: `bookings.attendee_id` references `users.id`.

### 3. Events and Bookings

- One event can receive multiple bookings.
- Each booking belongs to exactly one event.
- Relationship: **1:N (Events to Bookings)**.
- Foreign Key: `bookings.event_id` references `events.id`.

### Many-to-Many Relationship

Users and Events have a **Many-to-Many (M:N)** relationship through the Bookings table.

A user can attend multiple events, and an event can have multiple attendees. The Bookings table acts as the junction table connecting Users and Events.

The organizer relationship is separate from the attendance relationship.

## Entity Relationship Diagram (ERD)

The ERD illustrates the database structure, attributes, primary keys, foreign keys, and relationships between the three tables.

[View the EventHive ERD](https://drawsql.app/teams/uzzal-mistry/diagrams/eventhive-database-design)

## SQL Queries and Explanations

All four SQL queries are available in the `queries.sql` file.

### Query 1: Booking History

**Objective:** Retrieve complete booking history, including confirmed and cancelled bookings.

**Concepts Used:** `INNER JOIN`, `ORDER BY`.

**Explanation:** Joins the Users, Events, and Bookings tables to retrieve booking details along with attendee names and event titles. Cancelled bookings are also included. Results are sorted by booking ID in ascending order.

### Query 2: Events with No Booking History

**Objective:** Find events that have never received any booking.

**Concepts Used:** `NOT EXISTS`.

**Explanation:** Uses a correlated `NOT EXISTS` subquery to identify events that have no matching records in the Bookings table. Events with only cancelled bookings are excluded because they still have booking history.

### Query 3: Available Tech Events

**Objective:** Find upcoming tech events with available seats.

**Concepts Used:** `WHERE`, `AND`, `ORDER BY`.

**Explanation:** Filters events belonging to the tech category, having at least one available seat, and starting on or after February 1, 2027, at 09:00 Dhaka time. Results are ordered by event date and event ID in ascending order.

### Query 4: Ticket Sales and Revenue

**Objective:** Calculate confirmed bookings, total tickets sold, and revenue for popular events.

**Concepts Used:** `WHERE`, `GROUP BY`, `HAVING`, `COUNT()`, `SUM()`.

**Explanation:** Filters confirmed bookings, groups the results by event ID and title, and calculates the number of confirmed bookings, total tickets sold, and total revenue. The `HAVING` clause includes only events with more than two confirmed bookings. Results are sorted by revenue in descending order, followed by event ID in ascending order.

## Viva Video

The viva video explains the fundamental database concepts used in this project.

**Video Link:** [Watch the Viva Video](https://docs.google.com/document/d/1raDyVAKqVb248SMGKTuUFbl7r_-KWYtmttS4e7_NNFk/edit?tab=t.0)

Topics covered:

1. Primary Keys
2. Foreign Keys
3. Difference between WHERE and HAVING
4. Difference between INNER JOIN and LEFT JOIN

## Conclusion

This project demonstrates practical knowledge of PostgreSQL database design, relational relationships, constraints, and SQL queries.

Through EventHive, I gained hands-on experience in designing relational databases, maintaining data integrity, managing booking records, and generating meaningful reports using SQL.