-- ============================================================
-- Raquel Esperanza Medrano - Consultas
-- Digitalizado a partir de capturas de pantalla de pgAdmin
-- ============================================================

-- 1. Insertar propietario
INSERT INTO owners (
    first_name, last_name, company_name, email,
    phone, tax_id, address_line1, address_line2, city,
    state, country, postal_code, created_at, updated_at
)
VALUES (
    'Roberto', 'Magaña', 'Industris Diversas S.A. de C.V.',
    'robrtMaga@gmail.com', '708-101-4572x0265', 'M-45870216',
    'Paseo El Angel 17', NULL, 'San Salvador',
    'Ourense', 'El Salvador', '13164-7525',
    NOW(), NOW()
);
SELECT * FROM owners;


-- 2. Insertar alojamiento
INSERT INTO accommodations (accommodation_id, owner_id, accommodation_type_id, location_id,
    name, description, max_guests, bedroom_count, bathroom_count, base_price_per_night,
    currency_code, check_in_time, check_out_time, is_active, created_at, updated_at)
VALUES ('21', '10', '4', '16', 'Panoramic Getaway dan', 'espacio confortable',
    '4', '3', '2', '205.35', 'USD', '15:00:00', '12:00:00', 'F', '2026-04-17 01:23:25.356206',
    '2026-04-17 01:23:25.356206');



-- 4. Insertar pago
INSERT INTO bookings (booking_id, guest_id, accommodation_id, room_id, booking_status_id,
    check_in_date, check_out_date, adult_count, child_count, subtotal_amount, tax_amount,
    discount_amount, total_amount, special_requests, booking_reference, booked_at, created_at, updated_at)
VALUES ('101', '100', '8', NULL, '4', '2026-03-26', '2026-03-31', '3', '0', '817.49',
    '98.10', '5.08', '910.51', NULL, 'BK-OQ0IQ2R5', '2026-04-15 01:23:25.356206',
    '2026-04-15 01:23:25.356206', '2026-04-15 01:23:25.356206');
	
Select * FROM bookings

-- 5. SELECT Alojamientos activos. Filtrar activos
SELECT * FROM public.accommodations
WHERE is_active=true
ORDER BY accommodation_id ASC;


-- 6. SELECT Huéspedes por país. Filtrar por nacionalidad
SELECT * FROM public.guests
WHERE nationality = 'Irak'
ORDER BY guest_id ASC;

SELECT * FROM public.guests
WHERE nationality = 'Japón'
ORDER BY guest_id ASC;

SELECT * FROM public.guests
WHERE nationality = 'Iran'
ORDER BY guest_id ASC;


-- 7. SELECT Reservas por rango de fechas
SELECT booking_id, check_in_date, check_out_date FROM bookings
WHERE check_out_date BETWEEN '2026-03-03'
AND '2026-06-01';


-- 8. UPDATE Actualizar precio. Modificar precio
UPDATE accommodations
SET base_price_per_night = '600'
WHERE name = 'Panoramic Stay Ville';
select * from accommodations

-- 9. UPDATE Estado reserva. Actualizar estado
UPDATE booking_statuses
SET status_name = 'pending'
WHERE booking_status_id = 5;
select * from booking_statuses

-- 10. DELETE. Eliminar reseña. DELETE WHERE
DELETE FROM reviews WHERE review_id = 7;


-- 11. JOIN. Reservas + huésped, INNER JOIN
SELECT  a.first_name,
        a.last_name,
        b.total_nights,
        b.total_amount
FROM guests a
INNER JOIN bookings b
ON a.guest_id = b.guest_id;


-- 12. JOIN. Alojamiento completo. INNER JOIN múltiple
SELECT
    a.accommodation_id,
    a.name                     AS alojamiento,
    b.type_name                AS tipo,
    a.base_price_per_night     AS precio_noche,
    a.currency_code             AS moneda,
    a.max_guests                AS max_huespedes,
    a.bedroom_count              AS habitaciones,
    a.bathroom_count              AS sanitarios,
    a.check_in_time               AS hora_entrada,
    a.check_out_time               AS hora_salida,
    a.is_active                     AS activo
FROM accommodations AS a
INNER JOIN accommodation_types AS b ON a.accommodation_type_id = b.accommodation_type_id
WHERE a.is_active = TRUE
ORDER BY a.name ASC;


-- 13. JOIN. Pagos + reserva. JOIN combinado
SELECT
    b.booking_id             AS reserva_id,
    b.check_in_date          AS entrada,
    b.check_out_date         AS salida,
    b.total_amount           AS total_reserva,
    b.booking_status_id      AS estado_reserva,
    a.name                   AS alojamiento,
    p.payment_id             AS pago_id,
    p.amount                 AS monto_pagado,
    p.payment_date           AS fecha_pago,
    p.payment_method         AS metodo_pago,
    p.payment_status         AS estado_pago
FROM bookings AS b
INNER JOIN accommodations AS a ON b.accommodation_id = a.accommodation_id
INNER JOIN payments AS p ON p.booking_id = b.booking_id
ORDER BY b.check_in_date DESC;


-- 14. LEFT JOIN. Sin reseñas. Incluye nulls
SELECT
    a.accommodation_id,
    a.name              AS alojamiento,
    r.review_id,         -- NULL si no tiene reseña
    r.rating,             -- NULL si no tiene reseña
    r.review_title         -- NULL si no tiene reseña
FROM accommodations AS a
LEFT JOIN reviews AS r ON a.accommodation_id = r.accommodation_id
WHERE r.review_id IS NULL   -- solo los que NO tienen reseña
ORDER BY a.name ASC;


-- 15. LEFT JOIN. Sin reservas. Filtrar null
SELECT
    a.accommodation_id,
    a.name                      AS alojamiento,
    a.base_price_per_night      AS precio_noche,
    b.booking_id                 -- NULL si no tiene reserva
FROM accommodations AS a
LEFT JOIN bookings AS b ON a.accommodation_id = b.accommodation_id
WHERE b.booking_id IS NULL
ORDER BY a.name ASC;


-- 16. AGG. Total ingresos. SUM
SELECT SUM(total_amount)
AS total_reservaciones
FROM bookings;


-- 17. AGG. Promedio rating. AVG
SELECT
    ROUND(AVG(rating), 2)
    AS promedio_rating
FROM reviews;


-- 18. AGG. Top alojamientos. COUNT + LIMIT
SELECT
    a.accommodation_id,
    a.name                    AS alojamiento,
    COUNT(b.booking_id)       AS total_reservas
FROM accommodations AS a
INNER JOIN bookings AS b ON a.accommodation_id = b.accommodation_id
GROUP BY a.accommodation_id, a.name
ORDER BY total_reservas DESC
LIMIT 5;


-- 19. HAVING. Más de 3 reservas. GROUP BY + HAVING
SELECT
    a.accommodation_id,
    a.name                    AS alojamiento,
    COUNT(b.booking_id)       AS total_reservas
FROM accommodations AS a
INNER JOIN bookings AS b ON a.accommodation_id = b.accommodation_id
GROUP BY a.accommodation_id, a.name
HAVING COUNT(b.booking_id) > 3
ORDER BY total_reservas DESC;


-- 20. Subconsulta. Alojamiento más caro. Subquery
SELECT
    accommodation_id,
    name                        AS alojamiento,
    base_price_per_night        AS precio_noche
FROM accommodations
WHERE base_price_per_night = (
    SELECT MAX(base_price_per_night)
    FROM accommodations
);