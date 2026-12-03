-- =====================================================================
--  Tienda Digital de Videojuegos con Gestión de Licencias y Usuarios
--  Script de creación de tablas + 10 registros por tabla (PostgreSQL)
--  Docker lo ejecuta automáticamente la PRIMERA vez que se crea el
--  contenedor de la base de datos (carpeta /docker-entrypoint-initdb.d).
--  Para volver a ejecutarlo:  docker compose down -v && docker compose up -d
-- =====================================================================

-- Limpieza (orden inverso por las llaves foráneas)
DROP TABLE IF EXISTS licencias;
DROP TABLE IF EXISTS videojuegos;
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS desarrolladoras;

-- ---------------------------------------------------------------------
-- 1. DESARROLLADORAS
-- ---------------------------------------------------------------------
CREATE TABLE desarrolladoras (
    id              SERIAL       PRIMARY KEY,
    nombre_empresa  VARCHAR(100) NOT NULL UNIQUE,
    pais            VARCHAR(60)  NOT NULL
);

-- ---------------------------------------------------------------------
-- 2. VIDEOJUEGOS  (N videojuegos -> 1 desarrolladora)
-- ---------------------------------------------------------------------
CREATE TABLE videojuegos (
    id                SERIAL        PRIMARY KEY,
    titulo            VARCHAR(150)  NOT NULL,
    genero            VARCHAR(50)   NOT NULL,
    precio            NUMERIC(10,2) NOT NULL CHECK (precio > 0),
    desarrolladora_id INTEGER       NOT NULL,
    CONSTRAINT fk_videojuego_desarrolladora
        FOREIGN KEY (desarrolladora_id)
        REFERENCES desarrolladoras(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- ---------------------------------------------------------------------
-- 3. USUARIOS
-- ---------------------------------------------------------------------
CREATE TABLE usuarios (
    id              SERIAL       PRIMARY KEY,
    nickname        VARCHAR(50)  NOT NULL UNIQUE,
    correo          VARCHAR(120) NOT NULL UNIQUE
                    CHECK (correo ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    fecha_registro  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 4. LICENCIAS (tabla puente: un usuario compra licencias de videojuegos)
-- ---------------------------------------------------------------------
CREATE TABLE licencias (
    id                 SERIAL      PRIMARY KEY,
    fecha_compra       TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    codigo_activacion  VARCHAR(64) NOT NULL UNIQUE DEFAULT gen_random_uuid()::text,
    usuario_id         INTEGER     NOT NULL,
    videojuego_id      INTEGER     NOT NULL,
    CONSTRAINT fk_licencia_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuarios(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_licencia_videojuego
        FOREIGN KEY (videojuego_id)
        REFERENCES videojuegos(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =====================================================================
--  DATOS DE PRUEBA
--  11 desarrolladoras, 18 videojuegos, 12 usuarios y 25 licencias.
--  Las cantidades son distintas a propósito: hay desarrolladoras con
--  varios juegos, usuarios con varias compras y usuarios sin ninguna.
-- =====================================================================

INSERT INTO desarrolladoras (nombre_empresa, pais) VALUES
('Nintendo',            'Japón'),
('Rockstar Games',      'Estados Unidos'),
('CD Projekt Red',      'Polonia'),
('Ubisoft',             'Francia'),
('FromSoftware',        'Japón'),
('Mojang Studios',      'Suecia'),
('Naughty Dog',         'Estados Unidos'),
('Capcom',              'Japón'),
('Larian Studios',      'Bélgica'),
('Supergiant Games',    'Estados Unidos'),
('Team Cherry',         'Australia');

INSERT INTO videojuegos (titulo, genero, precio, desarrolladora_id) VALUES
('The Legend of Zelda: Tears of the Kingdom', 'Aventura',        1399.00, 1),
('Red Dead Redemption 2',                     'Acción',           899.00, 2),
('Cyberpunk 2077',                            'RPG',              799.00, 3),
('Assassin''s Creed Mirage',                  'Acción',           999.00, 4),
('Elden Ring',                                'RPG',             1199.00, 5),
('Minecraft',                                 'Sandbox',          549.00, 6),
('The Last of Us Part I',                     'Acción',          1299.00, 7),
('Resident Evil 4',                           'Survival Horror',  999.00, 8),
('Baldur''s Gate 3',                          'RPG',             1149.00, 9),
('Hades',                                     'Roguelike',        369.00, 10),
('Super Mario Bros. Wonder',                  'Plataformas',     1299.00, 1),
('Animal Crossing: New Horizons',             'Simulación',      1199.00, 1),
('Grand Theft Auto V',                        'Acción',           499.00, 2),
('The Witcher 3: Wild Hunt',                  'RPG',              399.00, 3),
('Sekiro: Shadows Die Twice',                 'Acción',           899.00, 5),
('Street Fighter 6',                          'Pelea',           1099.00, 8),
('Monster Hunter Wilds',                      'Acción',          1399.00, 8),
('Hollow Knight',                             'Metroidvania',     279.00, 11);

INSERT INTO usuarios (nickname, correo, fecha_registro) VALUES
('dark_link',     'darklink@gmail.com',      '2025-01-10 10:15:00'),
('pixel_queen',   'pixelqueen@outlook.com',  '2025-02-03 18:40:00'),
('neo_gamer',     'neo.gamer@yahoo.com',     '2025-03-21 09:05:00'),
('kratos_mx',     'kratos.mx@gmail.com',     '2025-04-14 22:30:00'),
('luna_byte',     'luna.byte@proton.me',     '2025-05-02 13:12:00'),
('speedrunner99', 'speed99@gmail.com',       '2025-06-18 16:45:00'),
('tarnished_01',  'tarnished01@hotmail.com', '2025-07-07 20:00:00'),
('creeper_boy',   'creeperboy@gmail.com',    '2025-08-25 11:25:00'),
('ellie_fan',     'elliefan@outlook.com',    '2025-09-30 08:50:00'),
('bard_master',   'bardmaster@gmail.com',    '2025-10-12 19:35:00'),
('mario_runner',  'mario.runner@gmail.com',  '2025-11-03 17:20:00'),
('retro_rex',     'retrorex@outlook.com',    '2026-01-20 12:00:00');

INSERT INTO licencias (fecha_compra, codigo_activacion, usuario_id, videojuego_id) VALUES
('2025-01-11 12:00:00', 'ZLDA-7K3M-Q9XP-2B4T', 1, 1),
('2025-02-05 19:10:00', 'RDR2-H8N1-L5VW-6C3J', 2, 2),
('2025-03-22 10:30:00', 'CYBR-4P7Q-T2MZ-9F1K', 3, 3),
('2025-04-15 23:05:00', 'ACMR-1D6S-R8YB-3N7H', 4, 4),
('2025-05-03 14:20:00', 'ELDN-5G2W-K7CX-8V4L', 5, 5),
('2025-06-19 17:00:00', 'MNCR-9J4T-B1QZ-5M6P', 6, 6),
('2025-07-08 21:15:00', 'TLOU-3R8F-N6HD-1X2W', 7, 7),
('2025-08-26 12:40:00', 'RE4R-6L1V-P9KS-4T8C', 8, 8),
('2025-10-01 09:10:00', 'BG3L-2M5Y-W7JN-0Q3R', 9, 9),
('2025-10-13 20:05:00', 'HADS-8B3C-Z4GT-7K1F', 10, 10),
('2025-10-20 18:30:00', 'SMBW-5T2K-H8QD-3L9N', 1, 11),
('2025-11-02 21:45:00', 'TW3W-9P4M-C1RZ-7B6X', 1, 14),
('2025-11-15 13:10:00', 'ACNH-2F7V-Q5LW-8D3K', 2, 12),
('2025-11-28 16:55:00', 'MNCR-4H9X-T6PB-2J5Q', 2, 6),
('2025-12-06 11:20:00', 'BG3L-7N1C-R3YK-9W4M', 3, 9),
('2025-12-24 22:40:00', 'TW3W-6D8Q-L2HS-5V1Z', 3, 14),
('2026-01-09 19:05:00', 'GTAV-3K5R-W9MT-1C7P', 4, 13),
('2026-02-14 20:30:00', 'TLOU-8B2N-F4QX-6H3D', 4, 7),
('2026-03-03 15:15:00', 'HOLK-1V6J-P8ZC-4R2T', 5, 18),
('2026-04-11 10:50:00', 'HADS-5Q3W-K7LB-9M8F', 6, 10),
('2026-05-19 23:25:00', 'SKRO-7C4D-X1NV-3P6H', 7, 15),
('2026-06-27 18:00:00', 'ELDN-2M9T-R5HQ-8K4W', 7, 5),
('2026-08-08 14:35:00', 'SF6L-6J3B-Z8WC-1T5Q', 8, 16),
('2026-09-21 21:10:00', 'MHWL-4R7P-D2KX-6N9B', 9, 17),
('2026-11-05 12:45:00', 'ZLDA-9W1H-C5QM-3V8T', 11, 1);
