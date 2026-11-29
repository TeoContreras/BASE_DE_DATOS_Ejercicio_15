-- Ejercicio 15 - Tablas en 3FN pasadas a SQLite
-- Generado a partir de ejercicio_15_3FN.xlsx
-- Uso: sqlite3 ejercicio_15.db < ejercicio_15.sql

PRAGMA foreign_keys = ON;

-- Borrado en orden inverso para poder re-ejecutar el script
DROP TABLE IF EXISTS estadistica;
DROP TABLE IF EXISTS par_equ;
DROP TABLE IF EXISTS partido;
DROP TABLE IF EXISTS equ_tor;
DROP TABLE IF EXISTS jugador;
DROP TABLE IF EXISTS equipo;
DROP TABLE IF EXISTS torneo;
DROP TABLE IF EXISTS videojuego;

-- ===================== CREACION DE TABLAS =====================
CREATE TABLE videojuego (
    id_videojuego TEXT PRIMARY KEY,
    titulo TEXT,
    genero TEXT,
    desarrolladora TEXT,
    fecha_de_lanzamiento TEXT,
    plataforma TEXT
);

CREATE TABLE torneo (
    id_torneo TEXT PRIMARY KEY,
    nombre TEXT,
    fecha_de_inicio TEXT,
    fecha_de_fin TEXT,
    premio_total_usd INTEGER,
    formato TEXT,
    id_videojuego TEXT NOT NULL,
    FOREIGN KEY (id_videojuego) REFERENCES videojuego(id_videojuego)
);

CREATE TABLE equipo (
    id_equipo TEXT PRIMARY KEY,
    nombre TEXT,
    sigla TEXT,
    pais_de_origen TEXT,
    fecha_de_fundacion TEXT,
    ranking INTEGER
);

CREATE TABLE jugador (
    id_jugador TEXT PRIMARY KEY,
    nickname TEXT,
    nombre_real TEXT,
    fecha_de_nacimiento TEXT,
    pais TEXT,
    rol_principal TEXT,
    id_equipo TEXT NOT NULL,
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);

CREATE TABLE equ_tor (
    id_equ_tor TEXT PRIMARY KEY,
    id_equipo TEXT NOT NULL,
    id_torneo TEXT NOT NULL,
    fecha_de_inscripcion TEXT,
    estado_de_inscripcion TEXT,
    UNIQUE (id_equipo, id_torneo),
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo),
    FOREIGN KEY (id_torneo) REFERENCES torneo(id_torneo)
);

CREATE TABLE partido (
    id_partido TEXT PRIMARY KEY,
    fecha_y_hora TEXT,
    fase_del_torneo TEXT,
    formato_bo3_bo5 TEXT,
    estado TEXT,
    id_torneo TEXT NOT NULL,
    FOREIGN KEY (id_torneo) REFERENCES torneo(id_torneo)
);

CREATE TABLE par_equ (
    id_par_equ TEXT PRIMARY KEY,
    id_partido TEXT NOT NULL,
    id_equipo TEXT NOT NULL,
    mapas_ganados INTEGER,
    UNIQUE (id_partido, id_equipo),
    FOREIGN KEY (id_partido) REFERENCES partido(id_partido),
    FOREIGN KEY (id_equipo) REFERENCES equipo(id_equipo)
);

CREATE TABLE estadistica (
    id_estadistica TEXT PRIMARY KEY,
    id_jugador TEXT NOT NULL,
    id_partido TEXT NOT NULL,
    bajas INTEGER,
    muertes INTEGER,
    asistencias INTEGER,
    dano_total INTEGER,
    UNIQUE (id_jugador, id_partido),
    FOREIGN KEY (id_jugador) REFERENCES jugador(id_jugador),
    FOREIGN KEY (id_partido) REFERENCES partido(id_partido)
);

-- ===================== CARGA DE DATOS =====================
INSERT INTO videojuego (id_videojuego, titulo, genero, desarrolladora, fecha_de_lanzamiento, plataforma) VALUES
    ('VJ001', 'Counter-Strike 2', 'Shooter táctico', 'Valve', '2023-09-27', 'PC'),
    ('VJ002', 'Valorant', 'Shooter táctico', 'Riot Games', '2020-06-02', 'PC'),
    ('VJ003', 'Rainbow Six Siege', 'Shooter táctico', 'Ubisoft', '2015-12-01', 'PC, PlayStation y Xbox'),
    ('VJ004', 'Overwatch 2', 'Shooter de héroes', 'Blizzard Entertainment', '2022-10-04', 'PC, PlayStation, Xbox y Switch'),
    ('VJ005', 'Halo Infinite', 'Shooter de arena', '343 Industries', '2021-11-15', 'PC y Xbox');

INSERT INTO torneo (id_torneo, nombre, fecha_de_inicio, fecha_de_fin, premio_total_usd, formato, id_videojuego) VALUES
    ('TO001', 'Copa Andina de Counter-Strike 2026', '2026-09-05', '2026-09-20', 50000, 'Round robin', 'VJ001'),
    ('TO002', 'Liga Cono Sur de Valorant 2026', '2026-10-10', '2026-11-08', 80000, 'Fase de grupos + playoffs', 'VJ002'),
    ('TO003', 'Copa Latam de Rainbow Six 2026', '2026-12-04', '2026-12-20', 40000, 'Doble eliminación', 'VJ003'),
    ('TO004', 'Campeonato Regional de Overwatch 2027', '2027-01-16', '2027-01-31', 60000, 'Suizo', 'VJ004'),
    ('TO005', 'Halo Cup Mercosur 2027', '2027-02-06', '2027-02-21', 30000, 'Eliminación directa', 'VJ005');

INSERT INTO equipo (id_equipo, nombre, sigla, pais_de_origen, fecha_de_fundacion, ranking) VALUES
    ('EQ001', 'Los Cóndores Esports', 'CDR', 'Argentina', '2018-03-10', 3),
    ('EQ002', 'Jaguares Gaming', 'JAG', 'Brasil', '2016-07-22', 1),
    ('EQ003', 'Tiburones del Pacífico', 'TDP', 'Chile', '2019-01-15', 5),
    ('EQ004', 'Águilas Doradas', 'AGD', 'Colombia', '2017-09-30', 2),
    ('EQ005', 'Lobos del Sur', 'LDS', 'Uruguay', '2020-05-18', 4);

INSERT INTO jugador (id_jugador, nickname, nombre_real, fecha_de_nacimiento, pais, rol_principal, id_equipo) VALUES
    ('JG001', 'Cóndor', 'Matías Sosa', '2002-05-14', 'Argentina', 'Entry fragger', 'EQ001'),
    ('JG002', 'Jaguar', 'Lucas Almeida', '2000-11-03', 'Brasil', 'AWPer', 'EQ002'),
    ('JG003', 'Marlin', 'Benjamín Rojas', '2003-02-27', 'Chile', 'Soporte', 'EQ003'),
    ('JG004', 'Halcón', 'Santiago Vargas', '2001-08-09', 'Colombia', 'Controlador', 'EQ004'),
    ('JG005', 'Lobo', 'Joaquín Pérez', '2004-01-21', 'Uruguay', 'Duelista', 'EQ005');

INSERT INTO equ_tor (id_equ_tor, id_equipo, id_torneo, fecha_de_inscripcion, estado_de_inscripcion) VALUES
    ('ET001', 'EQ001', 'TO001', '2026-08-10', 'Confirmada'),
    ('ET002', 'EQ002', 'TO001', '2026-08-12', 'Confirmada'),
    ('ET003', 'EQ003', 'TO001', '2026-08-15', 'Confirmada'),
    ('ET004', 'EQ004', 'TO002', '2026-09-20', 'Confirmada'),
    ('ET005', 'EQ005', 'TO002', '2026-09-22', 'Confirmada');

INSERT INTO partido (id_partido, fecha_y_hora, fase_del_torneo, formato_bo3_bo5, estado, id_torneo) VALUES
    ('PT001', '2026-09-06 18:00', 'Fase de grupos', 'BO3', 'Finalizado', 'TO001'),
    ('PT002', '2026-09-07 18:00', 'Fase de grupos', 'BO3', 'Finalizado', 'TO001'),
    ('PT003', '2026-09-08 18:00', 'Fase de grupos', 'BO3', 'Finalizado', 'TO001'),
    ('PT004', '2026-10-31 20:00', 'Fase de grupos', 'BO3', 'Finalizado', 'TO002'),
    ('PT005', '2026-11-07 20:00', 'Final', 'BO5', 'Finalizado', 'TO002');

INSERT INTO par_equ (id_par_equ, id_partido, id_equipo, mapas_ganados) VALUES
    ('PE001', 'PT001', 'EQ001', 1),
    ('PE002', 'PT001', 'EQ002', 2),
    ('PE003', 'PT002', 'EQ001', 2),
    ('PE004', 'PT002', 'EQ003', 0),
    ('PE005', 'PT003', 'EQ002', 2),
    ('PE006', 'PT003', 'EQ003', 0),
    ('PE007', 'PT004', 'EQ004', 2),
    ('PE008', 'PT004', 'EQ005', 1),
    ('PE009', 'PT005', 'EQ004', 2),
    ('PE010', 'PT005', 'EQ005', 3);

INSERT INTO estadistica (id_estadistica, id_jugador, id_partido, bajas, muertes, asistencias, dano_total) VALUES
    ('ES001', 'JG002', 'PT001', 54, 41, 12, 5420),
    ('ES002', 'JG001', 'PT002', 38, 24, 9, 3650),
    ('ES003', 'JG002', 'PT003', 33, 19, 7, 3310),
    ('ES004', 'JG004', 'PT004', 47, 39, 14, 6100),
    ('ES005', 'JG005', 'PT005', 78, 70, 21, 10230);
