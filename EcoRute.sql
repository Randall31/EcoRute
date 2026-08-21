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