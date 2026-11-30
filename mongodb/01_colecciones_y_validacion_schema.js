use("ligafacil_nosql");

db.createCollection("partidos_detalle", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["id_partido_sql", "liga", "equipo_local", "equipo_visitante", "estado", "eventos"],
      properties: {
        id_partido_sql: { bsonType: "int" },
        estado: { enum: ["Programado", "En Curso", "Finalizado", "Suspendido"] },
        equipo_local: {
          bsonType: "object",
          required: ["id_equipo", "nombre", "goles"],
          properties: { id_equipo: { bsonType: "int" }, nombre: { bsonType: "string" }, goles: { bsonType: "int", minimum: 0 } }
        },
        equipo_visitante: {
          bsonType: "object",
          required: ["id_equipo", "nombre", "goles"],
          properties: { id_equipo: { bsonType: "int" }, nombre: { bsonType: "string" }, goles: { bsonType: "int", minimum: 0 } }
        },
        eventos: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["minuto", "tipo_evento", "id_jugador", "jugador_nombre"],
            properties: {
              minuto: { bsonType: "int", minimum: 1 },
              tipo_evento: { enum: ["GOL", "TARJETA_AMARILLA", "TARJETA_ROJA", "AUTOGOL", "ASISTENCIA"] },
              id_jugador: { bsonType: "int" },
              jugador_nombre: { bsonType: "string" }
            }
          }
        }
      }
    }
  }
});

db.createCollection("incidencias_delegados", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["ticket_id", "id_delegado", "asunto", "categoria", "estado", "mensajes"],
      properties: {
        ticket_id: { bsonType: "string" },
        id_delegado: { bsonType: "int" },
        asunto: { bsonType: "string" },
        categoria: { enum: ["RECLAMO_PARTIDO", "APELACION_SANCIÓN", "REPROGRAMACION", "ERROR_REGISTRO"] },
        estado: { enum: ["ABIERTO", "EN_REVISION", "RESUELTO", "RECHAZADO"] },
        mensajes: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["emisor", "texto", "fecha_hora"],
            properties: { emisor: { bsonType: "string" }, texto: { bsonType: "string" }, fecha_hora: { bsonType: "date" } }
          }
        }
      }
    }
  }
});

db.createCollection("estadisticas_historicas_jugador");
