# LigaFácil — Arquitectura de Base de Datos Híbrida (SQL Server + MongoDB)

**Startup:** Hat-Trick  
**Curso:** Base de Datos (1ASI0400 / 1ASI0787) — NRC 8954  
**Docente:** Diego Rojas Sihuay  
**Período:** Universidad Peruana de Ciencias Aplicadas (UPC) — 2026-2  

---

## Descripción del Proyecto
**LigaFácil** es una plataforma integral para la gestión y organización de torneos deportivos amateur. Implementa una arquitectura de persistencia híbrida:
* **Modelo Relacional (SQL Server):** 15 tablas normalizadas en Tercera Forma Normal (3FN), restricciones de integridad referencial, procedimientos almacenados, funciones escalares, cursores y triggers de control automático.
* **Modelo NoSQL (MongoDB):** 3 colecciones documentales (`partidos_detalle`, `incidencias_delegados`, `estadisticas_historicas_jugador`) con validación `$jsonSchema`, patrones *Embedded Document*, *Extended Reference* y *Computed Pattern*, además de pipelines de agregación en tiempo real.

---

## Integrantes del Equipo (Startup Hat-Trick)

| Código | Apellidos y Nombres | Carrera | Rol / Aporte Principal |
| :--- | :--- | :--- | :--- |
| `u202410952` | Salhuana Yataco, Rolando Ruperto | Ingeniería de Software | Normalización 3FN, diagramas `.erd`, diseño NoSQL y consultas analíticas |
| `u201517312` | Damián Pereira, Luis Alberto | Ingeniería de Software | Coordinación, scripts DDL/DML integrales y módulos de incidencias |
| `u20241i411` | Gilvonio Pineda, Jhon Merick | Ingeniería de Software | Reglas de negocio disciplinarias y funciones escalares en T-SQL |
| `u202314972` | Rivas López, Shantal | Ing. de Sistemas de Información | Validación `$jsonSchema`, indexación y patrones NoSQL |
| `u202421686` | Zevallos Arones, José Willian | Ing. de Sistemas de Información | Procedimientos almacenados transaccionales y gestión de encuentros |
| `u20241E626` | Condori Apaza, Cristian Over | Ciencias de la Computación | Pipelines de agregación en MongoDB y análisis estadístico |

---

## Estructura del Repositorio

```text
Ligafacil-Database/
├── README.md
├── diagramas/
│   └── (Archivos .erd y exportaciones visuales lógico/físico/documentos)
├── sql-server/
│   ├── 01_ddl_creacion_tablas.sql
│   ├── 02_dml_carga_datos.sql
│   ├── 03_objetos_programables.sql
│   └── 04_consultas_por_integrante.sql
└── mongodb/
    ├── 01_colecciones_y_validacion_schema.js
    ├── 02_carga_datos_prueba.js
    └── 03_consultas_y_agregaciones.js
