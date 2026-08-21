CREATE DATABASE EcoRute;
GO

USE EcoRute;

GO

CREATE TABLE Sucursal(
	id_sucursal INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	direccion VARCHAR(255) NOT NULL,
	codigo_postal VARCHAR(20) NOT NULL
	);
GO
CREATE TABLE Cliente(
	id_cliente INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(100)NOT NULL,
	apellido VARCHAR(100) NOT NULL,
	correo VARCHAR(100) NOT NULL,
	telefono VARCHAR(20)NOT NULL
);
GO
CREATE TABLE Conductor(
	id_conductor INT IDENTITY(1,1) PRIMARY KEY,
	nombre VARCHAR(100)NOT NULL,
	apellido VARCHAR(100)NOT NULL,
	licencia VARCHAR(50) NOT NULL,
	telefono VARCHAR(20) NOT NULL,
	estado VARCHAR(30) NOT NULL,
)

GO
CREATE TABLE Paquete(
	id_paquete INT IDENTITY(1,1) PRIMARY KEY,
	id_remitente INT NOT NULL,
	id_destinario INT NOT NULL,
	peso DECIMAL(6,2) NOT NULL,
	descripcion TEXT,
	estado_actual VARCHAR(30) NOT NULL,
	FOREIGN KEY (id_remitente) REFERENCES Cliente(id_cliente),
	FOREIGN KEY(id_destinario) REFERENCES Cliente(id_cliente)
);

GO
CREATE TABLE RutaEnvio(
	id_ruta INT IDENTITY (1,1) PRIMARY KEY,
	id_paquete INT NOT NULL,
	id_conductor INT NOT NULL,
	id_sucursal_origen INT NOT NULL,
	id_sucursal_destino INT NOT NULL,
	fecha_asignacion DATETIME NOT NULL,
	fecha_entrega_estimada DATETIME NOT NULL,
	FOREIGN KEY (id_paquete)REFERENCES Paquete(id_paquete),
	FOREIGN KEY (id_conductor)REFERENCES Conductor(id_conductor),
	FOREIGN KEY (id_sucursal_origen)REFERENCES Sucursal(id_sucursal),
	FOREIGN KEY (id_sucursal_destino)REFERENCES Sucursal(id_sucursal),
);		

GO
CREATE TABLE HistorialMovimiento(
	id_movimiento INT IDENTITY(1,1) PRIMARY KEY,
	id_paquete INT NOT NULL,
	estado_paquete VARCHAR(30) NOT NULL,
	fecha_hora DATETIME NOT NULL,
	observacion VARCHAR(255),
	FOREIGN KEY (id_paquete) REFERENCES Paquete(id_paquete)
	
);
INSERT INTO Sucursal (nombre, direccion, codigo_postal) VALUES 
('Sucursal Central San José', 'Avenida Central, Calle 4', '10101'),
('Sucursal Alajuela', 'Costado este del parque central', '20101'),
('Sucursal Cartago', 'Frente a las ruinas', '30101');

INSERT INTO Cliente (nombre, apellido, correo, telefono) VALUES 
('Carlos', 'Mora', 'carlos.mora@email.com', '88881111'),
('María', 'Solís', 'maria.solis@email.com', '88882222'),
('Esteban', 'Brenes', 'esteban.brenes@email.com', '88883333'),
('Laura', 'Vargas', 'laura.vargas@email.com', '88884444');

INSERT INTO Conductor (nombre, apellido, licencia, telefono, estado) VALUES 
('Javier', 'Araya', 'LIC-98765', '87871111', 'Disponible'),
('Ana', 'Campos', 'LIC-12345', '87872222', 'En Ruta');

INSERT INTO Paquete (id_remitente, id_destinatario, peso_kg, dimensiones, descripcion, estado_actual) VALUES 
(1, 2, 2.50, '30x20x10 cm', 'Documentos importantes', 'Registrado'),
(3, 4, 5.00, '40x30x30 cm', 'Ropa y accesorios', 'En Bodega');

INSERT INTO RutaEnvio (id_paquete, id_conductor, id_sucursal_origen, id_sucursal_destino, fecha_asignacion, fecha_entrega_estimada) VALUES 
(1, 1, 1, 2, '2026-08-20 08:00:00', '2026-08-22 17:00:00'),
(2, 2, 1, 3, '2026-08-20 09:30:00', '2026-08-23 12:00:00');

INSERT INTO HistorialMovimiento (id_paquete, estado_paquete, fecha_hora, observacion) VALUES 
(1, 'Registrado', '2026-08-20 08:00:00', 'Paquete recibido en sucursal de origen'),
(2, 'En Bodega', '2026-08-20 09:30:00', 'Paquete almacenado a la espera de ruta');