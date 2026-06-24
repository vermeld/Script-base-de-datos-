[README.md](https://github.com/user-attachments/files/29276142/README.md)
# Nexus Gaming Center — Base de Datos

**Asignatura:** Base de Datos I Relacionales  
**Autores:** Gabriel Neculman y Abraham Fuentes  
**Sección:** 2  
**Profesor:** Michael Haner Campos Krol  
**Fecha:** 26-06-2026  
**Universidad:** Universidad Católica de Temuco

---

## ¿Qué es Nexus Gaming Center?

Nexus Gaming Center es un centro de alto rendimiento enfocado en el entrenamiento y desarrollo de jugadores de videojuegos competitivos (esports). Funciona como un gimnasio tradicional pero orientado a los deportes electrónicos: los clientes se suscriben a planes mensuales (Plata, Oro o Diamante) para acceder a cursos impartidos por entrenadores especializados y participar en torneos organizados por el centro.

---

## Estructura del proyecto

```
trabajo base de datos final/
├── nexus_gaming.sql   ← Script SQL completo (ejecutar en DBeaver)
└── README.md          ← Este archivo
```

---

## Requisitos

- MySQL 8.0 o superior
- DBeaver (u otro cliente MySQL)

---

## Cómo ejecutar el script

1. Abrir DBeaver
2. Conectarse a una instancia de MySQL
3. Ir a **File → Open File** y seleccionar `nexus_gaming.sql`
4. Ejecutar todo el script con **Ctrl + Alt + Enter** (o el botón "Execute Script")
5. Al finalizar, se mostrará una tabla de verificación con el total de registros por tabla

---

## Tablas de la base de datos

| Tabla        | Descripción                                              | Registros |
|--------------|----------------------------------------------------------|-----------|
| VIDEOJUEGO   | Juegos disponibles en el centro                          | 4         |
| ENTRENADOR   | Coaches especializados por área                          | 5         |
| JUGADOR      | Clientes/miembros del gimnasio                           | 11        |
| PLAN         | Planes de membresía (Plata, Oro, Diamante)               | 3         |
| CURSO        | Programas de entrenamiento por videojuego                | 5         |
| TORNEO       | Torneos organizados por el centro                        | 4         |
| INSCRIPCION  | Tabla pivote: relaciona JUGADOR, CURSO y PLAN            | 11        |

---

## Relaciones entre tablas

```
ENTRENADOR   ||--o{ CURSO
VIDEOJUEGO   ||--o{ CURSO
JUGADOR      ||--o{ INSCRIPCION
CURSO        ||--o{ INSCRIPCION
VIDEOJUEGO   ||--o{ TORNEO
INSCRIPCION  ||--|| PLAN
```

---

## Secciones del script SQL

### 1. DDL — Creación de tablas
Todas las tablas incluyen:
- `PRIMARY KEY` con `AUTO_INCREMENT`
- Campos `NOT NULL`
- Valores por defecto (`DEFAULT`)
- Restricciones `ENUM` para campos con valores cerrados
- `FOREIGN KEY` para mantener integridad referencial

### 2. DML — Poblamiento de datos
- 10 jugadores en la tabla principal
- Más de 30 registros distribuidos en las tablas secundarias
- Datos coherentes y realistas para el contexto de esports

### 3. Índices de optimización (7 índices)
| Índice                   | Tabla        | Columna          | Propósito                              |
|--------------------------|--------------|------------------|----------------------------------------|
| idx_curso_entrenador     | CURSO        | id_entrenador    | Optimiza JOINs con ENTRENADOR          |
| idx_curso_videojuego     | CURSO        | id_videojuego    | Optimiza JOINs con VIDEOJUEGO          |
| idx_inscripcion_jugador  | INSCRIPCION  | id_jugador       | Optimiza búsquedas por jugador         |
| idx_inscripcion_estado   | INSCRIPCION  | estado           | Optimiza filtros WHERE estado='Activo' |
| idx_torneo_videojuego    | TORNEO       | id_videojuego    | Optimiza JOINs con VIDEOJUEGO          |
| idx_jugador_nivel        | JUGADOR      | nivel            | Optimiza filtros y ORDER BY por nivel  |
| idx_torneo_fecha         | TORNEO       | fecha            | Optimiza ORDER BY y filtros por fecha  |

### 4. Vistas (3 vistas)
| Vista                        | Descripción                                                      |
|------------------------------|------------------------------------------------------------------|
| vista_inscripciones_activas  | Jugadores activos con su curso, videojuego y plan contratado     |
| vista_estadisticas_cursos    | Estadísticas de inscritos e ingresos por curso                   |
| vista_torneos_proximos       | Torneos futuros con días restantes para su realización           |

### 5. Consultas avanzadas (9 consultas)
| # | Técnica utilizada                        | Descripción                                               |
|---|------------------------------------------|-----------------------------------------------------------|
| 1 | Subconsulta con IN                       | Jugadores en cursos de juegos con +10M jugadores activos  |
| 2 | CONCAT, UPPER, LOWER, SUBSTRING, REPLACE | Formato y normalización de nombres y correos              |
| 3 | TIMESTAMPDIFF, DATEDIFF, DATE_FORMAT     | Edad de jugadores y días desde su inscripción             |
| 4 | COALESCE, IFNULL, IF                     | Clasificación Senior/Junior de entrenadores               |
| 5 | GROUP BY + HAVING                        | Cursos con más de 2 inscritos y estadísticas              |
| 6 | Subconsulta correlacionada               | Jugadores con plan más caro que el promedio               |
| 7 | CASE WHEN                                | Categoría interna de jugadores según nivel y plan         |
| 8 | UNION                                    | Lista combinada de entrenadores y jugadores               |
| 9 | DATE_ADD, DATE_FORMAT, DATEDIFF          | Torneos próximos en los siguientes 6 meses                |

### 6. Transacciones (2 bloques)
| # | Caso de negocio                                                         |
|---|-------------------------------------------------------------------------|
| 1 | Registrar un nuevo jugador e inscribirlo en un curso (operación atómica)|
| 2 | Cancelar la inscripción de un jugador suspendido                        |

---

## Verificación final

Al final del script se ejecuta automáticamente:

```sql
SELECT 'VIDEOJUEGO' AS tabla, COUNT(*) AS total_registros FROM VIDEOJUEGO
UNION ALL SELECT 'ENTRENADOR',  COUNT(*) FROM ENTRENADOR
UNION ALL SELECT 'JUGADOR',     COUNT(*) FROM JUGADOR
...
```

Esto confirma que todos los datos fueron insertados correctamente.
