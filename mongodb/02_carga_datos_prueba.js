use("ligafacil_nosql");

db.partidos_detalle.insertMany([
  {
    id_partido_sql: 1,
    liga: "Copa Interfacultades UPC",
    categoria: "Fulbito Varones",
    fase: "Fase de Grupos",
    fecha_numero: 1,
    estado: "Finalizado",
    sede: { nombre: "Complejo Villa", distrito: "Chorrillos" },
    arbitro: "Victor Carrillo",
    equipo_local: { id_equipo: 1, nombre: "FC Sistemas", logo_url: "http://img.com/sistemas.png", goles: 3 },
    equipo_visitante: { id_equipo: 2, nombre: "Real Computacion", logo_url: "http://img.com/comp.png", goles: 1 },
    eventos: [
      { minuto: 15, tipo_evento: "GOL", id_jugador: 1, jugador_nombre: "Jhon Gilvonio", equipo_id: 1 },
      { minuto: 40, tipo_evento: "TARJETA_AMARILLA", id_jugador: 2, jugador_nombre: "Luis Damián", equipo_id: 2 }
    ]
  }
]);

db.incidencias_delegados.insertMany([
  {
    ticket_id: "TICK-2026-001",
    id_delegado: 2,
    nombre_delegado: "Rolando Salhuana",
    equipo: "FC Sistemas",
    asunto: "Solicitud de corrección de autoría de gol minuto 15",
    categoria: "ERROR_REGISTRO",
    estado: "RESUELTO",
    mensajes: [
      { emisor: "Rolando Salhuana", texto: "Buenas tardes, el primer gol fue anotado por Gilvonio.", fecha_hora: new Date("2026-11-10T17:00:00Z") },
      { emisor: "Organizador (Diego Rojas)", texto: "Revisado el video oficial. Corrección aprobada.", fecha_hora: new Date("2026-11-10T18:30:00Z") }
    ]
  }
]);

db.estadisticas_historicas_jugador.insertMany([
  {
    id_jugador_sql: 1,
    nombres: "Jhon",
    apellidos: "Gilvonio",
    dni: "77665544",
    resumen_acumulado: { partidos_jugados: 12, goles_totales: 15, asistencias_totales: 6, tarjetas_amarillas: 2, tarjetas_rojas: 0 },
    historial_temporadas: [
      { temporada: "2026-2", liga: "Copa Interfacultades UPC", equipo: "FC Sistemas", goles: 3, asistencias: 1 }
    ]
  }
]);
