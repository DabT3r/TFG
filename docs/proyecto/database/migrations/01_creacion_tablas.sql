CREATE TABLE usuario (
    id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(254) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    fecha_registro DATE NOT NULL,
    rol VARCHAR(20) NOT NULL DEFAULT 'Usuario',
    
    CHECK (rol IN ('Usuario', 'Moderador', 'Administrador'))
);


CREATE TABLE juego (
    id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL UNIQUE,
    descripcion TEXT NOT NULL,
    historia TEXT NOT NULL,
    fecha_lanzamiento DATE NOT NULL,
    portada VARCHAR(255) NOT NULL
);


CREATE TABLE genero (
    id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE plataforma (
    id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE creador (
    id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    tipo VARCHAR(50) NOT NULL,
    biografia TEXT NOT NULL
);

CREATE TABLE valoracion (
    id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id SMALLINT UNSIGNED NOT NULL,
    juego_id SMALLINT UNSIGNED NOT NULL,
    puntuacion TINYINT UNSIGNED NOT NULL,
    fecha DATE NOT NULL,

    CHECK (puntuacion BETWEEN 1 AND 10),

    FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (juego_id) REFERENCES juego(id)
);

CREATE TABLE multimedia (
    id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(30) NOT NULL,
    url VARCHAR(255) NOT NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    fecha DATE NOT NULL,
    usuario_id SMALLINT UNSIGNED NOT NULL,
    juego_id SMALLINT UNSIGNED NOT NULL,

    CHECK (estado IN ('Pendiente', 'Aprobado', 'Rechazado')),

    FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (juego_id) REFERENCES juego(id)
);

CREATE TABLE multimedia (
    id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    juego_id SMALLINT UNSIGNED NOT NULL,
    usuario_id SMALLINT UNSIGNED NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    ruta VARCHAR(255) NOT NULL,
    estado VARCHAR(30) NOT NULL DEFAULT 'Pendiente',

    CHECK (estado IN ('Pendiente', 'Aprobado', 'Rechazado')),

    FOREIGN KEY (juego_id) REFERENCES juego(id),
    FOREIGN KEY (usuario_id) REFERENCES usuario(id)
);

CREATE TABLE juego_genero (
    juego_id SMALLINT UNSIGNED NOT NULL,
    genero_id SMALLINT UNSIGNED NOT NULL,

    PRIMARY KEY (juego_id, genero_id),

    FOREIGN KEY (juego_id) REFERENCES juego(id),
    FOREIGN KEY (genero_id) REFERENCES genero(id)
);

CREATE TABLE juego_plataforma (
    juego_id SMALLINT UNSIGNED NOT NULL,
    plataforma_id SMALLINT UNSIGNED NOT NULL,

    PRIMARY KEY (juego_id, plataforma_id),

    FOREIGN KEY (juego_id) REFERENCES juego(id),
    FOREIGN KEY (plataforma_id) REFERENCES plataforma(id)
);

CREATE TABLE juego_creador (
    juego_id SMALLINT UNSIGNED NOT NULL,
    creador_id SMALLINT UNSIGNED NOT NULL,

    PRIMARY KEY (juego_id, creador_id),

    FOREIGN KEY (juego_id) REFERENCES juego(id),
    FOREIGN KEY (creador_id) REFERENCES creador(id)
);