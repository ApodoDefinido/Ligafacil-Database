CREATE DATABASE LIGAFACIL;
GO
USE LIGAFACIL;
GO

CREATE TABLE ROL (
    id_rol INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
);

CREATE TABLE USUARIO (
    id_usuario INT IDENTITY(1,1) PRIMARY KEY,
    id_rol INT NOT NULL FOREIGN KEY REFERENCES ROL(id_rol),
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    contrasena_hash VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    fecha_registro DATETIME DEFAULT GETDATE()
);

CREATE TABLE LIGA (
    id_liga INT IDENTITY(1,1) PRIMARY KEY,
    id_usuario_organizador INT NOT NULL FOREIGN KEY REFERENCES USUARIO(id_usuario),
    nombre VARCHAR(100) NOT NULL,
    temporada VARCHAR(50) NOT NULL,
    estado VARCHAR(20) DEFAULT 'Activa' CHECK (estado IN ('Activa', 'Finalizada', 'En Inscripción'))
);

CREATE TABLE CATEGORIA (
    id_categoria INT IDENTITY(1,1) PRIMARY KEY,
    id_liga INT NOT NULL FOREIGN KEY REFERENCES LIGA(id_liga) ON DELETE CASCADE,
    nombre VARCHAR(100) NOT NULL,
    modalidad VARCHAR(50) NOT NULL
);

CREATE TABLE FASE (
    id_fase INT IDENTITY(1,1) PRIMARY KEY,
    id_categoria INT NOT NULL FOREIGN KEY REFERENCES CATEGORIA(id_categoria) ON DELETE CASCADE,
    nombre VARCHAR(50) NOT NULL,
    orden INT NOT NULL
);

CREATE TABLE FECHA (
    id_fecha INT IDENTITY(1,1) PRIMARY KEY,
    id_fase INT NOT NULL FOREIGN KEY REFERENCES FASE(id_fase) ON DELETE CASCADE,
    numero_fecha INT NOT NULL,
    fecha_programada DATE NOT NULL
);

CREATE TABLE ARBITRO (
    id_arbitro INT IDENTITY(1,1) PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni VARCHAR(8) NOT NULL UNIQUE,
    categoria_arbitral VARCHAR(50)
);

CREATE TABLE SEDE (
    id_sede INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    distrito VARCHAR(100) NOT NULL,
    tipo_superficie VARCHAR(50)
);

CREATE TABLE EQUIPO (
    id_equipo INT IDENTITY(1,1) PRIMARY KEY,
    id_categoria INT NOT NULL FOREIGN KEY REFERENCES CATEGORIA(id_categoria),
    id_usuario_delegado INT NOT NULL FOREIGN KEY REFERENCES USUARIO(id_usuario),
    nombre VARCHAR(100) NOT NULL,
    logo_url VARCHAR(255)
);

CREATE TABLE GRUPO (
    id_grupo INT IDENTITY(1,1) PRIMARY KEY,
    id_fase INT NOT NULL FOREIGN KEY REFERENCES FASE(id_fase),
    nombre VARCHAR(50) NOT NULL
);

CREATE TABLE PARTIDO (
    id_partido INT IDENTITY(1,1) PRIMARY KEY,
    id_fecha INT NOT NULL FOREIGN KEY REFERENCES FECHA(id_fecha),
    id_equipo_local INT NOT NULL FOREIGN KEY REFERENCES EQUIPO(id_equipo),
    id_equipo_visitante INT NOT NULL FOREIGN KEY REFERENCES EQUIPO(id_equipo),
    id_sede INT NOT NULL FOREIGN KEY REFERENCES SEDE(id_sede),
    id_arbitro INT NOT NULL FOREIGN KEY REFERENCES ARBITRO(id_arbitro),
    fecha_hora DATETIME NOT NULL,
    goles_local INT DEFAULT 0 CHECK (goles_local >= 0),
    goles_visitante INT DEFAULT 0 CHECK (goles_visitante >= 0),
    estado VARCHAR(20) DEFAULT 'Programado' CHECK (estado IN ('Programado', 'En Curso', 'Finalizado', 'Suspendido'))
);

CREATE TABLE JUGADOR (
    id_jugador INT IDENTITY(1,1) PRIMARY KEY,
    id_equipo INT NOT NULL FOREIGN KEY REFERENCES EQUIPO(id_equipo),
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    dni VARCHAR(8) NOT NULL UNIQUE,
    fecha_nacimiento DATE NOT NULL,
    numero_camiseta INT CHECK (numero_camiseta BETWEEN 1 AND 99),
    posicion VARCHAR(30)
);

CREATE TABLE TABLA_POSICIONES (
    id_posicion INT IDENTITY(1,1) PRIMARY KEY,
    id_grupo INT NOT NULL FOREIGN KEY REFERENCES GRUPO(id_grupo),
    id_equipo INT NOT NULL FOREIGN KEY REFERENCES EQUIPO(id_equipo),
    partidos_jugados INT DEFAULT 0,
    partidos_ganados INT DEFAULT 0,
    partidos_empatados INT DEFAULT 0,
    partidos_perdidos INT DEFAULT 0,
    goles_favor INT DEFAULT 0,
    goles_contra INT DEFAULT 0,
    diferencia_goles INT DEFAULT 0,
    puntos INT DEFAULT 0
);

CREATE TABLE ALINEACION_PARTIDO (
    id_alineacion INT IDENTITY(1,1) PRIMARY KEY,
    id_partido INT NOT NULL FOREIGN KEY REFERENCES PARTIDO(id_partido),
    id_jugador INT NOT NULL FOREIGN KEY REFERENCES JUGADOR(id_jugador),
    es_titular BIT DEFAULT 1,
    numero_camiseta INT,
    minutos_jugados INT DEFAULT 0
);

CREATE TABLE EVENTO_PARTIDO (
    id_evento INT IDENTITY(1,1) PRIMARY KEY,
    id_partido INT NOT NULL FOREIGN KEY REFERENCES PARTIDO(id_partido),
    id_jugador INT NOT NULL FOREIGN KEY REFERENCES JUGADOR(id_jugador),
    id_evento_relacionado INT NULL FOREIGN KEY REFERENCES EVENTO_PARTIDO(id_evento),
    minuto INT NOT NULL CHECK (minuto BETWEEN 1 AND 120),
    tipo_evento VARCHAR(50) NOT NULL CHECK (tipo_evento IN ('Gol', 'Tarjeta Amarilla', 'Tarjeta Roja', 'Autogol', 'Asistencia')),
    subtipo_evento VARCHAR(50),
    descripcion VARCHAR(255),
    multa_monto DECIMAL(10,2) DEFAULT 0.00,
    estado_pago VARCHAR(20) DEFAULT 'No Aplica' CHECK (estado_pago IN ('No Aplica', 'Pendiente', 'Pagado'))
);
GO
