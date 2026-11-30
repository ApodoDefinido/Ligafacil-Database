USE LIGAFACIL;
GO

-- INTEGRANTE 1: Salhuana Yataco, Rolando Ruperto
SELECT g.nombre AS Grupo, e.nombre AS Equipo, tp.partidos_jugados AS PJ, tp.partidos_ganados AS PG, tp.partidos_empatados AS PE, tp.partidos_perdidos AS PP, tp.goles_favor AS GF, tp.goles_contra AS GC, tp.diferencia_goles AS DG, tp.puntos AS PTS
FROM TABLA_POSICIONES tp
INNER JOIN EQUIPO e ON tp.id_equipo = e.id_equipo
INNER JOIN GRUPO g ON tp.id_grupo = g.id_grupo
ORDER BY tp.puntos DESC, tp.diferencia_goles DESC, tp.goles_favor DESC;

SELECT j.nombres + ' ' + j.apellidos AS Jugador, e.nombre AS Equipo, COUNT(ev.id_evento) AS TotalGoles
FROM EVENTO_PARTIDO ev
INNER JOIN JUGADOR j ON ev.id_jugador = j.id_jugador
INNER JOIN EQUIPO e ON j.id_equipo = e.id_equipo
WHERE ev.tipo_evento = 'Gol'
GROUP BY j.nombres, j.apellidos, e.nombre
ORDER BY TotalGoles DESC;

EXEC dbo.sp_RegistrarResultadoPartido @id_partido = 1, @goles_local = 3, @goles_visitante = 1;

-- INTEGRANTE 2: Rivas López, Shantal
SELECT j.dni, j.nombres + ' ' + j.apellidos AS Jugador, e.nombre AS Equipo, ev.tipo_evento AS Tarjeta, ev.multa_monto, ev.estado_pago
FROM EVENTO_PARTIDO ev
INNER JOIN JUGADOR j ON ev.id_jugador = j.id_jugador
INNER JOIN EQUIPO e ON j.id_equipo = e.id_equipo
WHERE ev.tipo_evento IN ('Tarjeta Amarilla', 'Tarjeta Roja') AND ev.estado_pago = 'Pendiente';

SELECT p.id_partido, f.fecha_programada, el.nombre AS Local, p.goles_local, p.goles_visitante, ev.nombre AS Visitante, s.nombre AS Sede
FROM PARTIDO p
INNER JOIN EQUIPO el ON p.id_equipo_local = el.id_equipo
INNER JOIN EQUIPO ev ON p.id_equipo_visitante = ev.id_equipo
INNER JOIN FECHA f ON p.id_fecha = f.id_fecha
INNER JOIN SEDE s ON p.id_sede = s.id_sede
WHERE (p.id_equipo_local = 1 AND p.id_equipo_visitante = 2) OR (p.id_equipo_local = 2 AND p.id_equipo_visitante = 1);

SELECT nombre AS Equipo, dbo.fn_CalcularEfectividadEquipo(id_equipo) AS Efectividad_Porcentaje
FROM EQUIPO;

-- INTEGRANTE 3: Zevallos Arones, José
SELECT s.nombre AS Sede, p.fecha_hora, el.nombre AS Local, ev.nombre AS Visitante, a.nombres + ' ' + a.apellidos AS Arbitro
FROM PARTIDO p
INNER JOIN SEDE s ON p.id_sede = s.id_sede
INNER JOIN EQUIPO el ON p.id_equipo_local = el.id_equipo
INNER JOIN EQUIPO ev ON p.id_equipo_visitante = ev.id_equipo
INNER JOIN ARBITRO a ON p.id_arbitro = a.id_arbitro
WHERE p.estado = 'Programado'
ORDER BY s.nombre, p.fecha_hora;

SELECT e.nombre AS Equipo, j.numero_camiseta, j.nombres + ' ' + j.apellidos AS Jugador, j.dni, j.posicion, DATEDIFF(YEAR, j.fecha_nacimiento, GETDATE()) AS Edad
FROM JUGADOR j
INNER JOIN EQUIPO e ON j.id_equipo = e.id_equipo
WHERE e.id_equipo = 1
ORDER BY j.numero_camiseta;

EXEC dbo.sp_AsignarArbitroPartido @id_partido = 2, @id_arbitro = 1;

-- INTEGRANTE 4: Gilvonio Pineda, Jhon Merick
SELECT j.nombres + ' ' + j.apellidos AS Jugador, e.nombre AS Equipo, COUNT(ev.id_evento) AS TotalAsistencias
FROM EVENTO_PARTIDO ev
INNER JOIN JUGADOR j ON ev.id_jugador = j.id_jugador
INNER JOIN EQUIPO e ON j.id_equipo = e.id_equipo
WHERE ev.tipo_evento = 'Asistencia'
GROUP BY j.nombres, j.apellidos, e.nombre
ORDER BY TotalAsistencias DESC;

SELECT j.dni, j.nombres + ' ' + j.apellidos AS Jugador, e.nombre AS Equipo, ev.minuto, ev.descripcion
FROM EVENTO_PARTIDO ev
INNER JOIN JUGADOR j ON ev.id_jugador = j.id_jugador
INNER JOIN EQUIPO e ON j.id_equipo = e.id_equipo
WHERE ev.tipo_evento = 'Tarjeta Roja';

SELECT nombres + ' ' + apellidos AS Jugador, dbo.fn_VerificarHabilitacionJugador(id_jugador) AS Habilitado
FROM JUGADOR;

-- INTEGRANTE 5: Condori Apaza, Cristian Over
SELECT a.nombres + ' ' + a.apellidos AS Arbitro, COUNT(DISTINCT p.id_partido) AS PartidosDirigidos, COUNT(ev.id_evento) AS TarjetasTotales
FROM ARBITRO a
LEFT JOIN PARTIDO p ON a.id_arbitro = p.id_arbitro
LEFT JOIN EVENTO_PARTIDO ev ON p.id_partido = ev.id_partido AND ev.tipo_evento IN ('Tarjeta Amarilla', 'Tarjeta Roja')
GROUP BY a.nombres, a.apellidos;

SELECT e.nombre AS Equipo, COUNT(ev.id_evento) AS TotalInfracciones
FROM EQUIPO e
INNER JOIN JUGADOR j ON e.id_equipo = j.id_equipo
INNER JOIN EVENTO_PARTIDO ev ON j.id_jugador = ev.id_jugador
WHERE ev.tipo_evento IN ('Tarjeta Amarilla', 'Tarjeta Roja')
GROUP BY e.nombre
ORDER BY TotalInfracciones ASC;

EXEC dbo.sp_RegistrarAlineacion @id_partido = 2, @id_jugador = 1, @es_titular = 1, @numero_camiseta = 10;

-- INTEGRANTE 6: Damián Pereira, Luis Alberto
SELECT j.nombres + ' ' + j.apellidos AS Jugador, SUM(ap.minutos_jugados) AS MinutosTotales
FROM ALINEACION_PARTIDO ap
INNER JOIN JUGADOR j ON ap.id_jugador = j.id_jugador
GROUP BY j.nombres, j.apellidos;

SELECT s.nombre AS Sede, s.tipo_superficie, SUM(p.goles_local + p.goles_visitante) AS TotalGolesAnotados
FROM SEDE s
INNER JOIN PARTIDO p ON s.id_sede = p.id_sede
GROUP BY s.nombre, s.tipo_superficie;

EXEC dbo.sp_CerrarFechaDeportiva @id_fecha = 1;
GO
