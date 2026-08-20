USE eventos_premier;

DELIMITER $$

-- Calcula el valor total de una reserva incluyendo IVA del 19%
CREATE FUNCTION calcular_total_reserva(precio_hora DECIMAL(10,2), horas DECIMAL(6,2))
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    DECLARE v_subtotal DECIMAL(12,2);
    DECLARE v_total DECIMAL(12,2);
    SET v_subtotal = precio_hora * horas;
    SET v_total = v_subtotal * 1.19;
    RETURN v_total;
END$$

-- Retorna 1 si el salon esta disponible en el rango solicitado, 0 si esta ocupado
CREATE FUNCTION verificar_disponibilidad(p_salon_id INT, p_fecha_inicio DATETIME, p_fecha_fin DATETIME)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_cruces INT;
    SELECT COUNT(*) INTO v_cruces
    FROM reservas
    WHERE id_salon = p_salon_id
      AND fecha_inicio < p_fecha_fin
      AND fecha_fin > p_fecha_inicio;

    IF v_cruces > 0 THEN
        RETURN 0;
    ELSE
        RETURN 1;
    END IF;
END$$

DELIMITER ;

-- Ejemplos de uso
-- SELECT calcular_total_reserva(120000, 4);
-- SELECT verificar_disponibilidad(1, '2026-09-10 14:00:00', '2026-09-10 18:00:00');
