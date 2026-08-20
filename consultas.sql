USE eventos_premier;

-- Vista con el resumen general de reservas
CREATE VIEW vista_resumen_reservas AS
SELECT
    c.nombre_completo AS cliente,
    s.nombre_salon AS salon,
    r.fecha_inicio,
    r.fecha_fin,
    r.valor_total AS total,
    s.estado
FROM reservas r
INNER JOIN clientes c ON r.id_cliente = c.id_cliente
INNER JOIN salones s ON r.id_salon = s.id_salon;

-- Reservas realizadas en un rango de fechas
SELECT *
FROM reservas
WHERE fecha_inicio BETWEEN '2026-09-01' AND '2026-09-30';

-- Salones con capacidad mayor a X personas y disponibles
SELECT nombre_salon, capacidad, precio_hora, estado
FROM salones
WHERE capacidad > 70
  AND estado = 'Disponible';

-- Clientes corporativos con mas de 3 reservas
SELECT c.nombre_completo, c.tipo_cliente, COUNT(r.id_reserva) AS total_reservas
FROM clientes c
INNER JOIN reservas r ON c.id_cliente = r.id_cliente
WHERE c.tipo_cliente = 'Corporativo'
GROUP BY c.id_cliente, c.nombre_completo, c.tipo_cliente
HAVING COUNT(r.id_reserva) > 3;

-- Version con subconsulta del mismo requerimiento
SELECT nombre_completo, tipo_cliente
FROM clientes
WHERE tipo_cliente = 'Corporativo'
  AND id_cliente IN (
        SELECT id_cliente
        FROM reservas
        GROUP BY id_cliente
        HAVING COUNT(*) > 3
  );

-- Consulta de la vista
SELECT * FROM vista_resumen_reservas;
