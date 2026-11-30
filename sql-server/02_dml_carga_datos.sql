USE LIGAFACIL;
GO

INSERT INTO ROL (nombre, descripcion) VALUES
('Organizador', 'Administra ligas y torneos'),
('Delegado', 'Gestiona equipo'),
('Jugador', 'Participa en partidos');

INSERT INTO USUARIO (id_rol, nombres, apellidos, correo, contrasena_hash, telefono) VALUES 
(1, 'Diego', 'Rojas', 'drojas@upc.edu.pe', 'hash123', '987654321'),
(2, 'Rolando', 'Salhuana', 'rsalhuana@gmail.com', 'hash456', '912345678'),
(2, 'Cristian', 'Condori', 'ccondori@gmail.com', 'hash789', '923456789');

INSERT INTO LIGA (id_usuario_organizador, nombre, temporada) VALUES (1, 'Copa Interfacultades UPC', '2026-2');
INSERT INTO CATEGORIA (id_liga, nombre, modalidad) VALUES (1, 'Fulbito Varones', 'Fútbol 7');
INSERT INTO FASE (id_categoria, nombre, orden) VALUES (1, 'Fase de Grupos', 1);
INSERT INTO FECHA (id_fase, numero_fecha, fecha_programada) VALUES (1, 1, '2026-11-10'), (1, 2, '2026-11-17');
INSERT INTO ARBITRO (nombres, apellidos, dni, categoria_arbitral) VALUES ('Victor', 'Carrillo', '09876543', 'Primera Nacional');
INSERT INTO SEDE (nombre, direccion, distrito, tipo_superficie) VALUES ('Complejo Villa', 'Av. Alameda del Premio Real', 'Chorrillos', 'Sintético');

INSERT INTO EQUIPO (id_categoria, id_usuario_delegado, nombre, logo_url) VALUES 
(1, 2, 'FC Sistemas', 'http://img.com/sistemas.png'),
(1, 3, 'Real Computacion', 'http://img.com/comp.png');

INSERT INTO GRUPO (id_fase, nombre) VALUES (1, 'Grupo A');

INSERT INTO PARTIDO (id_fecha, id_equipo_local, id_equipo_visitante, id_sede, id_arbitro, fecha_hora, goles_local, goles_visitante, estado) VALUES 
(1, 1, 2, 1, 1, '2026-11-10 15:00:00', 3, 1, 'Finalizado'),
(2, 2, 1, 1, 1, '2026-11-17 16:00:00', 0, 0, 'Programado');

INSERT INTO JUGADOR (id_equipo, nombres, apellidos, dni, fecha_nacimiento, numero_camiseta, posicion) VALUES 
(1, 'Jhon', 'Gilvonio', '77665544', '2002-05-12', 10, 'Delantero'),
(2, 'Luis', 'Damián', '66554433', '2000-08-20', 8, 'Centrocampista');

INSERT INTO TABLA_POSICIONES (id_grupo, id_equipo, partidos_jugados, partidos_ganados, partidos_empatados, partidos_perdidos, goles_favor, goles_contra, diferencia_goles, puntos) VALUES 
(1, 1, 1, 1, 0, 0, 3, 1, 2, 3),
(1, 2, 1, 0, 0, 1, 1, 3, -2, 0);

INSERT INTO ALINEACION_PARTIDO (id_partido, id_jugador, es_titular, numero_camiseta, minutos_jugados) VALUES 
(1, 1, 1, 10, 50),
(1, 2, 1, 8, 50);

INSERT INTO EVENTO_PARTIDO (id_partido, id_jugador, minuto, tipo_evento, subtipo_evento, descripcion, multa_monto, estado_pago) VALUES 
(1, 1, 15, 'Gol', 'Jugada Colectiva', 'Remate cruzado', 0.00, 'No Aplica'),
(1, 2, 22, 'Asistencia', 'Pase Filtrado', 'Asistencia al primer gol', 0.00, 'No Aplica'),
(1, 2, 40, 'Tarjeta Amarilla', 'Falta Táctica', 'Corte de avance', 15.00, 'Pendiente'),
(1, 2, 48, 'Tarjeta Roja', 'Doble Amarilla', 'Reincidencia en falta', 30.00, 'Pendiente');
GO
