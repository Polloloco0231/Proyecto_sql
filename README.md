# Sistema de Reservas - Eventos Premier S.A.S.

## Descripcion del proyecto

Eventos Premier S.A.S. es una empresa dedicada al alquiler de salones para reuniones, fiestas y conferencias. Este proyecto contiene la base de datos que digitaliza el manejo de reservas de la empresa, permitiendo controlar la disponibilidad de los salones, la gestion de clientes, los pagos y la generacion de reportes de uso mediante funciones, triggers y vistas en SQL.

## Estructura del repositorio

```
eventos_premier/
├── tablas.sql       -> base de datos, tablas, llaves foraneas y datos de prueba
├── funciones.sql         -> funciones calcular_total_reserva y verificar_disponibilidad
├── triggers.sql          -> triggers de control de estado y auditoria de precios
├── consultas.sql  -> vista_resumen_reservas y consultas solicitadas
└── README.md
```

## Instrucciones de ejecucion

El proyecto esta escrito para MySQL 8. Los scripts deben ejecutarse en orden:

1. Ejecutar `01_creacion_bd.sql` para crear la base de datos `bd_eventos_premier`, las tablas y cargar datos de ejemplo.
2. Ejecutar `02_funciones.sql` para crear las funciones personalizadas.
3. Ejecutar `03_triggers.sql` para crear los triggers de control y auditoria.
4. Ejecutar `04_vistas_consultas.sql` para crear la vista y probar las consultas.

Desde la terminal, por ejemplo:

```bash
mysql -u root -p < 01_creacion_bd.sql
mysql -u root -p < 02_funciones.sql
mysql -u root -p < 03_triggers.sql
mysql -u root -p < 04_vistas_consultas.sql
```

## Ejemplos de uso

### Funciones

```sql
SELECT calcular_total_reserva(120000, 4);
-- retorna el valor total con IVA del 19% para 4 horas a $120.000 la hora

SELECT verificar_disponibilidad(2, '2026-09-15 09:00:00', '2026-09-15 13:00:00');
-- retorna 1 si el salon 2 esta libre en ese horario, 0 si ya esta ocupado
```

### Triggers

```sql
-- al insertar una reserva, el salon cambia automaticamente a Ocupado
INSERT INTO reservas (id_cliente, id_salon, fecha_inicio, fecha_fin)
VALUES (1, 2, '2026-09-15 09:00:00', '2026-09-15 13:00:00');

-- al eliminarla, el salon vuelve a Disponible
DELETE FROM reservas WHERE id_reserva = 1;

-- al actualizar el precio de un salon, queda registro en auditoria_precios
UPDATE salones SET precio_hora = 130000 WHERE id_salon = 1;
SELECT * FROM auditoria_precios;
```

### Consultas

```sql
SELECT * FROM vista_resumen_reservas;

SELECT * FROM reservas
WHERE fecha_inicio BETWEEN '2026-09-01' AND '2026-09-30';
```

## Autor

Daniel José Sierra Ricaurte
