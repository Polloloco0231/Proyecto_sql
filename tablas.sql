DROP DATABASE IF EXISTS eventos_premier;
CREATE DATABASE eventos_premier;
USE eventos_premier;

CREATE TABLE salones (
    id_salon INT AUTO_INCREMENT PRIMARY KEY,
    nombre_salon VARCHAR(100) NOT NULL,
    capacidad INT NOT NULL,
    precio_hora DECIMAL(10,2) NOT NULL,
    estado VARCHAR(20) NOT NULL DEFAULT 'Disponible',
    encargado VARCHAR(100)
);

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    identificacion VARCHAR(30) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    correo VARCHAR(100),
    tipo_cliente VARCHAR(20) NOT NULL
);

CREATE TABLE reservas (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_salon INT NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    total_horas DECIMAL(6,2),
    valor_total DECIMAL(12,2),
    CONSTRAINT fk_reserva_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    CONSTRAINT fk_reserva_salon FOREIGN KEY (id_salon) REFERENCES salones(id_salon)
);

CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_reserva INT NOT NULL,
    fecha_pago DATE NOT NULL,
    monto DECIMAL(12,2) NOT NULL,
    metodo_pago VARCHAR(20) NOT NULL,
    CONSTRAINT fk_pago_reserva FOREIGN KEY (id_reserva) REFERENCES reservas(id_reserva)
);

CREATE TABLE auditoria_precios (
    id_auditoria INT AUTO_INCREMENT PRIMARY KEY,
    id_salon INT NOT NULL,
    usuario VARCHAR(100),
    fecha_cambio DATETIME DEFAULT CURRENT_TIMESTAMP,
    precio_anterior DECIMAL(10,2),
    precio_nuevo DECIMAL(10,2),
    CONSTRAINT fk_auditoria_salon FOREIGN KEY (id_salon) REFERENCES salones(id_salon)
);


INSERT INTO salones (nombre_salon, capacidad, precio_hora, estado, encargado) VALUES
('Salon Girasol', 80, 120000, 'Disponible', 'Marcela Ortiz'),
('Salon Bosque Azul', 150, 200000, 'Disponible', 'Felipe Rangel'),
('Salon Estelar', 40, 90000, 'En mantenimiento', 'Yuliana Cortes'),
('Salon Horizonte', 300, 350000, 'Disponible', 'Andres Villamizar'),
('Salon Cascada', 60, 110000, 'Disponible', 'Camila Duarte');

INSERT INTO clientes (nombre_completo, identificacion, telefono, correo, tipo_cliente) VALUES
('Rodrigo Nieto Salcedo', '13456789', '3157894561', 'rodrigo.nieto@correo.com', 'Individual'),
('Grupo Textilex S.A.S.', '900123456', '3012223344', 'contacto@textilex.com', 'Corporativo'),
('Paula Escamilla', '1098765432', '3204567891', 'paula.escamilla@correo.com', 'Individual'),
('Inversiones Rionegro Ltda.', '900876543', '3186547890', 'ventas@rionegro.com', 'Corporativo'),
('Sebastian Moncada', '1122334455', '3009876541', 'sebastian.moncada@correo.com', 'Individual'),
('Distribuidora El Faro S.A.S.', '900456321', '3145558899', 'gerencia@elfaro.com', 'Corporativo');