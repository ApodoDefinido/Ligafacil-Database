USE LIGAFACIL;
GO

CREATE PROCEDURE sp_RegistrarResultadoPartido
    @id_partido INT, @goles_local INT, @goles_visitante INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE PARTIDO SET goles_local = @goles_local, goles_visitante = @goles_visitante, estado = 'Finalizado' WHERE id_partido = @id_partido;
END;
GO

CREATE FUNCTION fn_CalcularEfectividadEquipo (@id_equipo INT)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @puntos INT, @pj INT, @efectividad DECIMAL(5,2);
    SELECT @puntos = puntos, @pj = partidos_jugados FROM TABLA_POSICIONES WHERE id_equipo = @id_equipo;
    IF @pj = 0 SET @efectividad = 0.00;
    ELSE SET @efectividad = (@puntos * 100.0) / (@pj * 3);
    RETURN @efectividad;
END;
GO

CREATE PROCEDURE sp_AsignarArbitroPartido
    @id_partido INT, @id_arbitro INT
AS
BEGIN
    UPDATE PARTIDO SET id_arbitro = @id_arbitro WHERE id_partido = @id_partido;
END;
GO

CREATE FUNCTION fn_VerificarHabilitacionJugador (@id_jugador INT)
RETURNS BIT
AS
BEGIN
    DECLARE @rojas INT, @habilitado BIT = 1;
    SELECT @rojas = COUNT(*) FROM EVENTO_PARTIDO WHERE id_jugador = @id_jugador AND tipo_evento = 'Tarjeta Roja';
    IF @rojas > 0 SET @habilitado = 0;
    RETURN @habilitado;
END;
GO

CREATE PROCEDURE sp_RegistrarAlineacion
    @id_partido INT, @id_jugador INT, @es_titular BIT, @numero_camiseta INT
AS
BEGIN
    INSERT INTO ALINEACION_PARTIDO (id_partido, id_jugador, es_titular, numero_camiseta) 
    VALUES (@id_partido, @id_jugador, @es_titular, @numero_camiseta);
END;
GO

CREATE PROCEDURE sp_CerrarFechaDeportiva @id_fecha INT
AS
BEGIN
    UPDATE PARTIDO SET estado = 'Finalizado' WHERE id_fecha = @id_fecha AND estado = 'En Curso';
END;
GO

CREATE TRIGGER trg_ActualizarTablaPosiciones
ON PARTIDO
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(estado)
    BEGIN
        UPDATE tp
        SET tp.partidos_jugados = tp.partidos_jugados + 1,
            tp.partidos_ganados = tp.partidos_ganados + CASE WHEN i.goles_local > i.goles_visitante THEN 1 ELSE 0 END,
            tp.partidos_empatados = tp.partidos_empatados + CASE WHEN i.goles_local = i.goles_visitante THEN 1 ELSE 0 END,
            tp.partidos_perdidos = tp.partidos_perdidos + CASE WHEN i.goles_local < i.goles_visitante THEN 1 ELSE 0 END,
            tp.goles_favor = tp.goles_favor + i.goles_local,
            tp.goles_contra = tp.goles_contra + i.goles_visitante,
            tp.diferencia_goles = tp.diferencia_goles + (i.goles_local - i.goles_visitante),
            tp.puntos = tp.puntos + CASE 
                WHEN i.goles_local > i.goles_visitante THEN 3
                WHEN i.goles_local = i.goles_visitante THEN 1
                ELSE 0 END
        FROM TABLA_POSICIONES tp
        INNER JOIN inserted i ON tp.id_equipo = i.id_equipo_local
        INNER JOIN deleted d ON i.id_partido = d.id_partido
        WHERE i.estado = 'Finalizado' AND d.estado <> 'Finalizado';
    END
END;
GO

CREATE PROCEDURE sp_ReporteDisciplinarioCritico
    @minimo_infracciones INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @minimo_infracciones < 1
            THROW 50001, 'El umbral mínimo de infracciones debe ser mayor o igual a 1.', 1;

        SELECT e.nombre AS Equipo,
               COUNT(ev.id_evento) AS TotalInfracciones,
               (SELECT COUNT(*) FROM JUGADOR j2 WHERE j2.id_equipo = e.id_equipo) AS TotalPlantilla
        FROM EQUIPO e
        INNER JOIN JUGADOR j ON e.id_equipo = j.id_equipo
        INNER JOIN EVENTO_PARTIDO ev ON j.id_jugador = ev.id_jugador
        WHERE ev.tipo_evento IN ('Tarjeta Amarilla', 'Tarjeta Roja')
        GROUP BY e.id_equipo, e.nombre
        HAVING COUNT(ev.id_evento) >= @minimo_infracciones
        ORDER BY TotalInfracciones DESC;
    END TRY
    BEGIN CATCH
        SELECT ERROR_NUMBER() AS CodigoError, ERROR_MESSAGE() AS MensajeError;
    END CATCH
END;
GO

CREATE PROCEDURE sp_AuditoriaJugadoresCursor
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id_jugador INT, @nombre_completo VARCHAR(200), @rojas INT, @goles INT, @estado_jugador VARCHAR(50);

    BEGIN TRY
        DECLARE cur_jugadores CURSOR FOR
        SELECT id_jugador, nombres + ' ' + apellidos FROM JUGADOR;

        OPEN cur_jugadores;
        FETCH NEXT FROM cur_jugadores INTO @id_jugador, @nombre_completo;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @rojas = COUNT(*) FROM EVENTO_PARTIDO WHERE id_jugador = @id_jugador AND tipo_evento = 'Tarjeta Roja';
            SELECT @goles = COUNT(*) FROM EVENTO_PARTIDO WHERE id_jugador = @id_jugador AND tipo_evento = 'Gol';

            IF @rojas > 0
                SET @estado_jugador = 'SUSPENDIDO POR ROJA';
            ELSE IF @goles >= 1
                SET @estado_jugador = 'HABILITADO - GOLEADOR';
            ELSE
                SET @estado_jugador = 'HABILITADO - REGULAR';

            PRINT 'Jugador: ' + @nombre_completo + ' | Goles: ' + CAST(@goles AS VARCHAR) + ' | Estado: ' + @estado_jugador;

            FETCH NEXT FROM cur_jugadores INTO @id_jugador, @nombre_completo;
        END

        CLOSE cur_jugadores;
        DEALLOCATE cur_jugadores;
    END TRY
    BEGIN CATCH
        IF CURSOR_STATUS('global', 'cur_jugadores') >= 0
        BEGIN
            CLOSE cur_jugadores;
            DEALLOCATE cur_jugadores;
        END
        SELECT ERROR_NUMBER() AS CodigoError, ERROR_MESSAGE() AS MensajeError;
    END CATCH
END;
GO
