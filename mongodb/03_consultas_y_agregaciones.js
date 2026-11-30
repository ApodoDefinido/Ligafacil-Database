use("ligafacil_nosql");

// INTEGRANTE 1: Salhuana Yataco, Rolando Ruperto
db.partidos_detalle.find({ id_partido_sql: 1 }, { equipo_local: 1, equipo_visitante: 1, eventos: 1 });
db.partidos_detalle.aggregate([
  { $unwind: "$eventos" },
  { $match: { "eventos.tipo_evento": "GOL" } },
  { $group: { _id: "$eventos.jugador_nombre", totalGoles: { $sum: 1 } } },
  { $sort: { totalGoles: -1 } },
  { $limit: 5 }
]);

// INTEGRANTE 2: Rivas López, Shantal
db.incidencias_delegados.find({ estado: "EN_REVISION" });
db.incidencias_delegados.updateOne(
  { ticket_id: "TICK-2026-001" },
  { $push: { mensajes: { emisor: "Organizador", texto: "Se ha revisado el reclamo.", fecha_hora: new Date() } } }
);

// INTEGRANTE 3: Zevallos Arones, José
db.partidos_detalle.find({ "sede.nombre": "Complejo Villa", estado: "Programado" });
db.estadisticas_historicas_jugador.find({ dni: "77665544" });

// INTEGRANTE 4: Gilvonio Pineda, Jhon Merick
db.partidos_detalle.aggregate([
  { $unwind: "$eventos" },
  { $match: { "eventos.tipo_evento": { $in: ["TARJETA_AMARILLA", "TARJETA_ROJA"] } } },
  { $group: { _id: "$eventos.tipo_evento", cantidad: { $sum: 1 } } }
]);
db.estadisticas_historicas_jugador.updateOne(
  { id_jugador_sql: 1 },
  { $inc: { "resumen_acumulado.goles_totales": 1 } }
);

// INTEGRANTE 5: Condori Apaza, Cristian Over
db.incidencias_delegados.aggregate([
  { $group: { _id: "$categoria", totalReclamos: { $sum: 1 } } }
]);
db.partidos_detalle.find({ $expr: { $gt: [{ $add: ["$equipo_local.goles", "$equipo_visitante.goles"] }, 3] } });

// INTEGRANTE 6: Damián Pereira, Luis Alberto
db.incidencias_delegados.find({ ticket_id: "TICK-2026-001" }, { mensajes: 1 });
db.partidos_detalle.updateOne(
  { id_partido_sql: 1 },
  { $pull: { eventos: { minuto: 40, tipo_evento: "TARJETA_AMARILLA" } } }
);
