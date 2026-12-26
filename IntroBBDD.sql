-- Proyecto 4: SQL - Consultas sobre la base de datos de vuelos
-- Base de datos: demo (PostgreSQL / esquema bookings)

-- 1. Vuelos cuyo estado es On Time.
SELECT flight_id, flight_no
FROM bookings.flights
WHERE status = 'On Time';


-- 2. Reservas cuyo importe total supera 1.000.000 de rublos.
SELECT *
FROM bookings.bookings
WHERE total_amount > 1000000;


-- 3. Todos los datos de los modelos de aviones disponibles.
-- En esta versión de la base de datos la tabla se llama aircrafts_data.
SELECT *
FROM bookings.aircrafts_data;


-- 4. Identificadores de vuelo realizados con un Boeing 737 (código 733).
SELECT flight_id
FROM bookings.flights
WHERE aircraft_code = '733';


-- 5. Información detallada de los tickets de pasajeros cuyo nombre empieza por Irina.
SELECT
    t.*,
    tf.flight_id,
    tf.fare_conditions,
    tf.amount
FROM bookings.tickets AS t
LEFT JOIN bookings.ticket_flights AS tf
    ON t.ticket_no = tf.ticket_no
WHERE t.passenger_name ILIKE 'Irina%';


-- 6. Ciudades que tienen más de un aeropuerto.
SELECT
    city,
    COUNT(*) AS numero_aeropuertos
FROM bookings.airports
GROUP BY city
HAVING COUNT(*) > 1
ORDER BY numero_aeropuertos DESC, city;


-- 7. Número de vuelos por modelo de avión.
SELECT
    a.model,
    COUNT(f.flight_id) AS numero_vuelos
FROM bookings.flights AS f
JOIN bookings.aircrafts_data AS a
    ON f.aircraft_code = a.aircraft_code
GROUP BY a.aircraft_code, a.model
ORDER BY numero_vuelos DESC, a.model;


-- 8. Reservas que contienen más de un billete (varios pasajeros).
SELECT
    b.*,
    COUNT(t.ticket_no) AS numero_billetes
FROM bookings.bookings AS b
JOIN bookings.tickets AS t
    ON b.book_ref = t.book_ref
GROUP BY b.book_ref
HAVING COUNT(t.ticket_no) > 1
ORDER BY numero_billetes DESC;


-- 9. Vuelos cuya salida real se produjo con más de una hora de retraso.
SELECT
    flight_id,
    flight_no,
    scheduled_departure,
    actual_departure,
    actual_departure - scheduled_departure AS retraso
FROM bookings.flights
WHERE actual_departure > scheduled_departure + INTERVAL '1 hour'
ORDER BY retraso DESC;
