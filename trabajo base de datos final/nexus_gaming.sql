-- ============================================================
-- NEXUS GAMING CENTER - Base de Datos Completa
-- Asignatura: Base de Datos I Relacionales
-- Autores: Gabriel Neculman y Abraham Fuentes
-- Fecha: 26-06-2026
-- ============================================================

DROP DATABASE IF EXISTS Nexus_gaming;
CREATE DATABASE Nexus_gaming;
USE Nexus_gaming;

-- ============================================================
-- SECCIÓN 1: DDL - CREACIÓN DE TABLAS
-- ============================================================

CREATE TABLE VIDEOJUEGO (
    id_videojuego INT PRIMARY KEY AUTO_INCREMENT,
    nombre        VARCHAR(100) NOT NULL,
    genero        ENUM('RPG','Acción','Shooter','Pelea','Deportes','Estrategia') NOT NULL DEFAULT 'Acción',
    desarrollador VARCHAR(100) NOT NULL DEFAULT 'Desconocido',
    anio_estreno  DATE,
    jugadores_activos_mundialmente INT DEFAULT 0
);

CREATE TABLE ENTRENADOR (
    id_entrenador    INT PRIMARY KEY AUTO_INCREMENT,
    nombre           VARCHAR(100) NOT NULL,
    apellido         VARCHAR(100) NOT NULL,
    especialidad     ENUM('E-Sports','Táctica','Preparación física','Mentalidad','Análisis de juego') NOT NULL DEFAULT 'E-Sports',
    correo           VARCHAR(150) NOT NULL,
    telefono_laboral CHAR(20) DEFAULT 'Sin teléfono',
    experiencia_anios INT DEFAULT 0
);

CREATE TABLE JUGADOR (
    id_jugador      INT PRIMARY KEY AUTO_INCREMENT,
    nombre          VARCHAR(100) NOT NULL,
    apellido        VARCHAR(100) NOT NULL,
    correo          VARCHAR(150) NOT NULL,
    telefono        CHAR(20),
    fecha_nacimiento DATE NOT NULL,
    nivel           ENUM('Principiante','Intermedio','Avanzado','Profesional') NOT NULL DEFAULT 'Principiante'
);

CREATE TABLE PLAN (
    id_plan    INT PRIMARY KEY AUTO_INCREMENT,
    nombre     ENUM('Plata','Oro','Diamante') NOT NULL,
    precio     DECIMAL(10,2) NOT NULL,
    beneficios TEXT NOT NULL
);

CREATE TABLE CURSO (
    id_curso       INT PRIMARY KEY AUTO_INCREMENT,
    nombre         VARCHAR(100) NOT NULL,
    descripcion    TEXT DEFAULT 'Sin descripción',
    duracion_horas INT NOT NULL DEFAULT 20,
    id_entrenador  INT NOT NULL,
    id_videojuego  INT NOT NULL,
    CONSTRAINT fk_curso_entrenador FOREIGN KEY (id_entrenador) REFERENCES ENTRENADOR(id_entrenador),
    CONSTRAINT fk_curso_videojuego FOREIGN KEY (id_videojuego) REFERENCES VIDEOJUEGO(id_videojuego)
);

CREATE TABLE TORNEO (
    id_torneo     INT PRIMARY KEY AUTO_INCREMENT,
    nombre        VARCHAR(100) NOT NULL,
    fecha         DATE NOT NULL,
    hora_inicio   TIME NOT NULL DEFAULT '10:00:00',
    hora_termino  TIME NOT NULL DEFAULT '18:00:00',
    premio        VARCHAR(150) DEFAULT 'Por definir',
    descripcion   TEXT,
    max_jugadores SMALLINT DEFAULT 32,
    id_videojuego INT NOT NULL,
    CONSTRAINT fk_torneo_videojuego FOREIGN KEY (id_videojuego) REFERENCES VIDEOJUEGO(id_videojuego)
);

-- Tabla pivote: INSCRIPCION relaciona JUGADOR con CURSO y PLAN
CREATE TABLE INSCRIPCION (
    id_inscripcion   INT PRIMARY KEY AUTO_INCREMENT,
    fecha_inscripcion DATE NOT NULL,
    estado           ENUM('Activo','Cancelado','Pendiente','Suspendido') NOT NULL DEFAULT 'Pendiente',
    id_jugador       INT NOT NULL,
    id_curso         INT NOT NULL,
    id_plan          INT NOT NULL,
    CONSTRAINT fk_inscripcion_jugador FOREIGN KEY (id_jugador) REFERENCES JUGADOR(id_jugador),
    CONSTRAINT fk_inscripcion_curso   FOREIGN KEY (id_curso)   REFERENCES CURSO(id_curso),
    CONSTRAINT fk_inscripcion_plan    FOREIGN KEY (id_plan)    REFERENCES PLAN(id_plan)
);

-- ============================================================
-- SECCIÓN 2: DML - POBLAMIENTO DE DATOS
-- ============================================================

-- VIDEOJUEGO
INSERT INTO VIDEOJUEGO (nombre, genero, desarrollador, anio_estreno, jugadores_activos_mundialmente) VALUES
('League of Legends', 'RPG',      'Riot Games',        '2009-10-27', 150000000),
('Valorant',          'Acción',   'Riot Games',        '2020-06-02',  22000000),
('Counter-Strike 2',  'Shooter',  'Valve Corporation', '2023-09-23',  30000000),
('Street Fighter 6',  'Pelea',    'Capcom',            '2023-06-02',   5000000);

-- ENTRENADOR
INSERT INTO ENTRENADOR (nombre, apellido, especialidad, correo, telefono_laboral, experiencia_anios) VALUES
('Carlos',    'Méndez',   'E-Sports',            'carlos.mendez@nexus.cl',    '+56912345678', 6),
('Laura',     'Gutiérrez','Táctica',             'laura.gutierrez@nexus.cl',  '+56987654321', 4),
('Andrés',    'Pérez',    'Preparación física',  'andres.perez@nexus.cl',     '+56911223344', 8),
('Valentina', 'Rojas',    'Mentalidad',          'valentina.rojas@nexus.cl',  '+56955667788', 3),
('Felipe',    'Navarro',  'Análisis de juego',   'felipe.navarro@nexus.cl',   '+56944556677', 5);

-- PLAN
INSERT INTO PLAN (nombre, precio, beneficios) VALUES
('Plata',    17450.00, '4 sesiones mensuales, acceso a sala básica, evaluación inicial'),
('Oro',      25900.00, '8 sesiones mensuales, acceso a sala premium, coaching personalizado, análisis de partidas'),
('Diamante', 34900.00, 'Sesiones ilimitadas, entrenador dedicado, acceso 24/7, análisis avanzado, prioridad en torneos');

-- JUGADOR (10 registros — tabla principal)
INSERT INTO JUGADOR (nombre, apellido, correo, telefono, fecha_nacimiento, nivel) VALUES
('María',      'López',    'maria.lopez@gmail.com',      '+56912345001', '2002-04-18', 'Avanzado'),
('Diego',      'Ramírez',  'diego.ramirez@gmail.com',    '+56912345002', '2000-09-02', 'Intermedio'),
('Sofía',      'Torres',   'sofia.torres@gmail.com',     '+56912345003', '2004-12-10', 'Principiante'),
('Matías',     'Fuentes',  'matias.fuentes@gmail.com',   '+56912345004', '2001-03-25', 'Profesional'),
('Camila',     'Vargas',   'camila.vargas@gmail.com',    '+56912345005', '2003-07-14', 'Intermedio'),
('Sebastián',  'Castro',   'sebastian.castro@gmail.com', '+56912345006', '1999-11-30', 'Avanzado'),
('Valentina',  'Muñoz',    'valentina.munoz@gmail.com',  '+56912345007', '2005-02-08', 'Principiante'),
('Nicolás',    'Herrera',  'nicolas.herrera@gmail.com',  '+56912345008', '2002-06-19', 'Intermedio'),
('Isidora',    'Silva',    'isidora.silva@gmail.com',    '+56912345009', '2001-09-05', 'Avanzado'),
('Tomás',      'Reyes',    'tomas.reyes@gmail.com',      '+56912345010', '2003-12-22', 'Principiante');

-- CURSO
INSERT INTO CURSO (nombre, descripcion, duracion_horas, id_entrenador, id_videojuego) VALUES
('Fundamentos LoL',         'Curso básico de League of Legends: mecánicas, roles y mapa.',               20, 1, 1),
('Tácticas Valorant',       'Estrategias competitivas, comunicación en equipo y aim training.',           30, 2, 2),
('CS2 Profesional',         'Técnicas avanzadas: economía, granadas y posicionamiento.',                  25, 3, 3),
('LoL Ranked Climb',        'Programa para subir de rango: mentalidad y análisis de errores.',            35, 4, 1),
('Street Fighter Básico',   'Fundamentos de fighting games: frames, combos y okizeme.',                   20, 5, 4);

-- TORNEO
INSERT INTO TORNEO (nombre, fecha, hora_inicio, hora_termino, premio, descripcion, max_jugadores, id_videojuego) VALUES
('Copa Nexus LoL',   '2025-09-12', '14:00:00', '20:00:00', '500.000 CLP', 'Torneo interno de League of Legends para miembros Nexus.',  16, 1),
('Desafío Valorant', '2025-10-05', '15:00:00', '21:00:00', '300.000 CLP', 'Competencia de equipos Valorant, modalidad 5v5.',            20, 2),
('Liga CS2 Nexus',   '2025-11-20', '13:00:00', '19:00:00', '400.000 CLP', 'Campeonato CS2 con clasificatoria interna.',                 24, 3),
('Battle SF6',       '2025-12-15', '16:00:00', '22:00:00', '200.000 CLP', 'Torneo Street Fighter 6, formato eliminación directa.',      32, 4);

-- INSCRIPCION (tabla pivote, 10 registros)
INSERT INTO INSCRIPCION (fecha_inscripcion, estado, id_jugador, id_curso, id_plan) VALUES
('2025-07-01', 'Activo',     1, 1, 2),
('2025-07-02', 'Activo',     2, 2, 1),
('2025-07-03', 'Cancelado',  3, 3, 1),
('2025-07-04', 'Activo',     4, 4, 3),
('2025-07-05', 'Activo',     5, 2, 2),
('2025-07-06', 'Pendiente',  6, 5, 3),
('2025-07-07', 'Activo',     7, 1, 1),
('2025-07-08', 'Suspendido', 8, 3, 2),
('2025-07-09', 'Activo',     9, 4, 3),
('2025-07-10', 'Activo',    10, 5, 1);

-- ============================================================
-- SECCIÓN 3: ÍNDICES DE OPTIMIZACIÓN
-- ============================================================

-- Optimiza JOINs entre CURSO y ENTRENADOR (FK frecuente en consultas)
CREATE INDEX idx_curso_entrenador    ON CURSO(id_entrenador);

-- Optimiza JOINs entre CURSO y VIDEOJUEGO (FK frecuente en consultas)
CREATE INDEX idx_curso_videojuego    ON CURSO(id_videojuego);

-- Optimiza búsquedas de inscripciones por jugador (FK + WHERE frecuente)
CREATE INDEX idx_inscripcion_jugador ON INSCRIPCION(id_jugador);

-- Optimiza filtros por estado (WHERE estado = 'Activo' muy frecuente)
CREATE INDEX idx_inscripcion_estado  ON INSCRIPCION(estado);

-- Optimiza JOINs entre TORNEO y VIDEOJUEGO (FK frecuente en reportes)
CREATE INDEX idx_torneo_videojuego   ON TORNEO(id_videojuego);

-- Optimiza filtros y ORDER BY por nivel de jugador en reportes
CREATE INDEX idx_jugador_nivel       ON JUGADOR(nivel);

-- Optimiza ORDER BY fecha y filtros de torneos próximos
CREATE INDEX idx_torneo_fecha        ON TORNEO(fecha);

-- ============================================================
-- SECCIÓN 4: VISTAS
-- ============================================================

-- Vista 1: Inscripciones activas con detalle de jugador, curso y plan
CREATE OR REPLACE VIEW vista_inscripciones_activas AS
SELECT
    CONCAT(j.nombre, ' ', j.apellido) AS jugador,
    j.nivel,
    c.nombre        AS curso,
    v.nombre        AS videojuego,
    p.nombre        AS plan,
    p.precio        AS precio_plan,
    i.fecha_inscripcion,
    i.estado
FROM INSCRIPCION i
JOIN JUGADOR    j ON i.id_jugador    = j.id_jugador
JOIN CURSO      c ON i.id_curso      = c.id_curso
JOIN VIDEOJUEGO v ON c.id_videojuego = v.id_videojuego
JOIN PLAN       p ON i.id_plan       = p.id_plan
WHERE i.estado = 'Activo';

-- Vista 2: Estadísticas de cursos (inscritos, ingresos, promedio de precio por plan)
CREATE OR REPLACE VIEW vista_estadisticas_cursos AS
SELECT
    c.nombre                          AS curso,
    v.nombre                          AS videojuego,
    CONCAT(e.nombre,' ',e.apellido)   AS entrenador,
    e.especialidad,
    c.duracion_horas,
    COUNT(i.id_inscripcion)           AS total_inscritos,
    AVG(p.precio)                     AS precio_promedio_plan,
    SUM(p.precio)                     AS ingresos_totales,
    MAX(p.precio)                     AS plan_mas_caro,
    MIN(p.precio)                     AS plan_mas_barato
FROM CURSO c
JOIN VIDEOJUEGO  v ON c.id_videojuego = v.id_videojuego
JOIN ENTRENADOR  e ON c.id_entrenador  = e.id_entrenador
LEFT JOIN INSCRIPCION i ON c.id_curso  = i.id_curso
LEFT JOIN PLAN        p ON i.id_plan   = p.id_plan
GROUP BY c.id_curso, c.nombre, v.nombre, e.nombre, e.apellido, e.especialidad, c.duracion_horas;

-- Vista 3: Torneos próximos con días restantes
CREATE OR REPLACE VIEW vista_torneos_proximos AS
SELECT
    t.nombre        AS torneo,
    v.nombre        AS videojuego,
    v.genero,
    t.fecha,
    t.hora_inicio,
    t.hora_termino,
    t.premio,
    t.max_jugadores,
    DATEDIFF(t.fecha, CURDATE()) AS dias_restantes
FROM TORNEO t
JOIN VIDEOJUEGO v ON t.id_videojuego = v.id_videojuego
WHERE t.fecha >= CURDATE()
ORDER BY t.fecha ASC;

-- ============================================================
-- SECCIÓN 5: CONSULTAS AVANZADAS
-- ============================================================

-- Consulta 1: SUBCONSULTA — Jugadores inscritos en cursos de juegos con más de 10M de jugadores activos
SELECT
    CONCAT(j.nombre, ' ', j.apellido) AS jugador,
    j.nivel,
    j.correo
FROM JUGADOR j
WHERE j.id_jugador IN (
    SELECT i.id_jugador
    FROM INSCRIPCION i
    JOIN CURSO      c ON i.id_curso      = c.id_curso
    JOIN VIDEOJUEGO v ON c.id_videojuego = v.id_videojuego
    WHERE v.jugadores_activos_mundialmente > 10000000
);

-- Consulta 2: FUNCIONES DE TEXTO — Nombre en mayúsculas, usuario del correo y largo
SELECT
    UPPER(CONCAT(nombre, ' ', apellido))                AS nombre_completo,
    LOWER(correo)                                        AS correo_normalizado,
    SUBSTRING(correo, 1, LOCATE('@', correo) - 1)       AS usuario,
    REPLACE(correo, '@gmail.com', '@nexus.cl')           AS correo_nexus,
    LENGTH(CONCAT(nombre, apellido))                     AS largo_nombre
FROM JUGADOR
ORDER BY nombre ASC;

-- Consulta 3: FUNCIONES DE FECHA — Edad de jugadores y días desde inscripción
SELECT
    CONCAT(j.nombre, ' ', j.apellido)           AS jugador,
    j.fecha_nacimiento,
    TIMESTAMPDIFF(YEAR, j.fecha_nacimiento, CURDATE()) AS edad,
    i.fecha_inscripcion,
    DATEDIFF(CURDATE(), i.fecha_inscripcion)     AS dias_inscrito,
    DATE_FORMAT(i.fecha_inscripcion, '%d/%m/%Y') AS fecha_formateada,
    DATE_ADD(i.fecha_inscripcion, INTERVAL 30 DAY) AS vencimiento_primer_mes
FROM JUGADOR j
JOIN INSCRIPCION i ON j.id_jugador = i.id_jugador;

-- Consulta 4: COALESCE / IFNULL / IF — Clasificación de entrenadores
SELECT
    CONCAT(nombre, ' ', apellido)                    AS entrenador,
    especialidad,
    COALESCE(telefono_laboral, 'No registrado')       AS telefono,
    IFNULL(experiencia_anios, 0)                      AS anios_experiencia,
    IF(experiencia_anios >= 5, 'Senior', 'Junior')    AS categoria
FROM ENTRENADOR
ORDER BY experiencia_anios DESC;

-- Consulta 5: GROUP BY + HAVING — Cursos con al menos 2 inscritos
SELECT
    c.nombre                                                AS curso,
    COUNT(i.id_inscripcion)                                 AS total_inscritos,
    SUM(CASE WHEN i.estado = 'Activo' THEN 1 ELSE 0 END)   AS inscritos_activos,
    AVG(p.precio)                                           AS precio_promedio_plan
FROM CURSO c
LEFT JOIN INSCRIPCION i ON c.id_curso = i.id_curso
LEFT JOIN PLAN        p ON i.id_plan  = p.id_plan
GROUP BY c.id_curso, c.nombre
HAVING COUNT(i.id_inscripcion) >= 2
ORDER BY total_inscritos DESC;

-- Consulta 6: SUBCONSULTA CORRELACIONADA — Jugadores con plan más caro que el promedio de planes
SELECT
    CONCAT(j.nombre, ' ', j.apellido) AS jugador,
    j.nivel,
    p.nombre  AS plan,
    p.precio
FROM JUGADOR j
JOIN INSCRIPCION i ON j.id_jugador = i.id_jugador
JOIN PLAN        p ON i.id_plan    = p.id_plan
WHERE p.precio > (SELECT AVG(precio) FROM PLAN)
ORDER BY p.precio DESC;

-- Consulta 7: CASE WHEN — Categoría interna de cada jugador según nivel y plan
SELECT
    CONCAT(j.nombre, ' ', j.apellido) AS jugador,
    j.nivel,
    p.nombre AS plan,
    CASE
        WHEN j.nivel = 'Profesional' AND p.nombre = 'Diamante' THEN 'Élite Nexus'
        WHEN j.nivel IN ('Avanzado','Profesional')              THEN 'Alto rendimiento'
        WHEN j.nivel = 'Intermedio'                             THEN 'En desarrollo'
        ELSE                                                         'Iniciando'
    END AS categoria_nexus
FROM JUGADOR j
JOIN INSCRIPCION i ON j.id_jugador = i.id_jugador
JOIN PLAN        p ON i.id_plan    = p.id_plan;

-- Consulta 8: UNION — Lista combinada de entrenadores y jugadores del sistema
SELECT
    CONCAT(nombre, ' ', apellido) AS persona,
    'Entrenador'                  AS rol,
    correo,
    especialidad                  AS detalle
FROM ENTRENADOR
UNION
SELECT
    CONCAT(nombre, ' ', apellido) AS persona,
    'Jugador'                     AS rol,
    correo,
    nivel                         AS detalle
FROM JUGADOR
ORDER BY rol, persona;

-- Consulta 9: DATE_ADD y filtro — Torneos en los próximos 6 meses con formato de fecha
SELECT
    nombre                                              AS torneo,
    DATE_FORMAT(fecha, '%d/%m/%Y')                      AS fecha_legible,
    premio,
    max_jugadores,
    DATEDIFF(fecha, CURDATE())                          AS dias_para_torneo,
    DATE_ADD(fecha, INTERVAL -7 DAY)                    AS fecha_limite_inscripcion
FROM TORNEO
WHERE fecha BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 6 MONTH)
ORDER BY fecha ASC;

-- ============================================================
-- SECCIÓN 6: TRANSACCIONES
-- ============================================================

-- Transacción 1: Registrar nuevo jugador e inscribirlo en un curso (operación atómica)
START TRANSACTION;

    INSERT INTO JUGADOR (nombre, apellido, correo, telefono, fecha_nacimiento, nivel)
    VALUES ('Roberto', 'Contreras', 'roberto.contreras@gmail.com', '+56912345011', '2003-05-15', 'Principiante');

    SET @nuevo_jugador = LAST_INSERT_ID();

    INSERT INTO INSCRIPCION (fecha_inscripcion, estado, id_jugador, id_curso, id_plan)
    VALUES (CURDATE(), 'Activo', @nuevo_jugador, 1, 1);

COMMIT;

-- Transacción 2: Cancelar inscripción de un jugador suspendido (con ROLLBACK si falla)
START TRANSACTION;

    UPDATE INSCRIPCION
    SET estado = 'Cancelado'
    WHERE id_jugador = 8 AND estado = 'Suspendido';

    -- Si la actualización fuera inválida, se ejecutaría ROLLBACK
    -- En este caso confirmamos porque el estado es correcto
COMMIT;

-- ============================================================
-- VERIFICACIÓN FINAL DE DATOS INSERTADOS
-- ============================================================

SELECT 'VIDEOJUEGO'  AS tabla, COUNT(*) AS total_registros FROM VIDEOJUEGO
UNION ALL
SELECT 'ENTRENADOR',  COUNT(*) FROM ENTRENADOR
UNION ALL
SELECT 'JUGADOR',     COUNT(*) FROM JUGADOR
UNION ALL
SELECT 'PLAN',        COUNT(*) FROM PLAN
UNION ALL
SELECT 'CURSO',       COUNT(*) FROM CURSO
UNION ALL
SELECT 'TORNEO',      COUNT(*) FROM TORNEO
UNION ALL
SELECT 'INSCRIPCION', COUNT(*) FROM INSCRIPCION;
