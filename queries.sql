-- query 1 : Bookings history
select 
  bookings.id as bookings_id,
  users.name as attendee_name,
  events.id as event_id,
  events.title as event_title,
  bookings.tickets_booked,
  bookings.total_price,
  bookings.status
  
  from bookings
  INNER JOIN  users ON users.id= bookings.attendee_id
  INNER JOIN events ON events.id = bookings.event_id
  ORDER BY bookings.id ASC;

-- query 2: events with no bookings history
select 
  events.id AS event_id,
  events.title,
  events.category
  from events
WHERE NOT EXISTS(
  SELECT 1
  FROM bookings
  WHERE bookings.event_id = events.id
)
ORDER BY events.id ASC;


-- query 3: available tech event
SELECT 
  id as event_id,
  title,
  available_seats,
  price 
  From events
  WHERE category='tech'
  AND available_seats>0
  AND date>= '2027-02-01 09:00:00+06'
  ORDER BY date ASC, id ASC

  
  -- query 4: Ticket sales and revenue
  select 
  events.id as event_id,
  events.title,
  COUNT (bookings.id) as confromed_bookings,
  SUM(bookings.tickets_booked) as ticked_sold,
  SUM(bookings.total_price) as revenue
  FROM events 
  INNER JOIN bookings on events.id=bookings.event_id
  WHERE bookings.status='confirmed'
  GROUP BY events.id, events.title
  HAVING COUNT(bookings.id)>2
  ORDER BY revenue DESC , events.id ASC;

