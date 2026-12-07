-- ============================================================================
-- DESAFÍO 3 - CONSULTAS EN MÚLTIPLES TABLAS
-- Alumno: Jorge Leiva
-- Base de datos: desafio3_jorge_leiva_111
-- ============================================================================

-- ============================================================================
-- REQUERIMIENTO 1 (1 Punto)
-- Crea y agrega al entregable las consultas para completar el setup de acuerdo
-- a lo pedido.
-- ============================================================================

-- Creación de la base de datos: desafio3_tuNombre_tuApellido_3digitos
CREATE DATABASE desafio3_jorge_leiva_111;

-- En terminal psql, descomenta la siguiente línea para conectarte:
-- \c desafio3_jorge_leiva_111;
-- En pgAdmin 4, déjala comentada: crea la base, haz Refresh en Databases,
-- abre Query Tool sobre desafio3_jorge_leiva_111 y ejecuta desde aquí abajo.

-- Tabla usuarios: id SERIAL (sin PRIMARY KEY, igual que en la presentación)
-- y rol VARCHAR libre, sin restricciones.
CREATE TABLE usuarios (
    id SERIAL,
    email VARCHAR,
    nombre VARCHAR,
    apellido VARCHAR,
    rol VARCHAR
);

INSERT INTO usuarios (email, nombre, apellido, rol)
VALUES ('jorge.leiva@email.com', 'Jorge', 'Leiva', 'administrador');

INSERT INTO usuarios (email, nombre, apellido, rol)
VALUES ('maria.gonzalez@email.com', 'María', 'González', 'usuario');

INSERT INTO usuarios (email, nombre, apellido, rol)
VALUES ('carlos.silva@email.com', 'Carlos', 'Silva', 'usuario');

INSERT INTO usuarios (email, nombre, apellido, rol)
VALUES ('ana.torres@email.com', 'Ana', 'Torres', 'usuario');

INSERT INTO usuarios (email, nombre, apellido, rol)
VALUES ('pedro.rojas@email.com', 'Pedro', 'Rojas', 'usuario');

-- Tabla posts (artículos): titulo sin tilde para evitar comillas dobles.
CREATE TABLE posts (
    id SERIAL,
    titulo VARCHAR,
    contenido TEXT,
    fecha_creacion TIMESTAMP,
    fecha_actualizacion TIMESTAMP,
    destacado BOOLEAN,
    usuario_id BIGINT
);

-- Posts 1 y 2: usuario administrador (usuario_id = 1).
INSERT INTO posts (titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id)
VALUES (
    'Introducción a SQL',
    'Guía básica para comenzar con consultas en bases de datos relacionales.',
    '2024-01-10 10:00:00',
    '2024-01-10 12:00:00',
    true,
    1
);

INSERT INTO posts (titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id)
VALUES (
    'Consultas con JOIN',
    'Cómo cruzar información entre múltiples tablas usando INNER y LEFT JOIN.',
    '2024-01-15 14:30:00',
    '2024-01-16 09:00:00',
    true,
    1
);

-- Posts 3 y 4: usuarios que no son administrador (usuario_id = 2 y 3).
INSERT INTO posts (titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id)
VALUES (
    'Funciones de agregado',
    'Uso práctico de COUNT, AVG y MAX en PostgreSQL.',
    '2024-01-20 09:15:00',
    '2024-01-20 11:00:00',
    false,
    2
);

INSERT INTO posts (titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id)
VALUES (
    'Agrupación con GROUP BY',
    'Cómo agrupar registros y filtrar grupos con HAVING.',
    '2024-01-25 16:45:00',
    '2024-01-26 10:30:00',
    false,
    3
);

-- Post 5: sin usuario_id asignado (NULL).
INSERT INTO posts (titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id)
VALUES (
    'Artículo sin autor',
    'Este artículo todavía no tiene un usuario asignado.',
    '2024-02-01 08:00:00',
    '2024-02-01 08:00:00',
    false,
    NULL
);

-- Tabla comentarios
CREATE TABLE comentarios (
    id SERIAL,
    contenido TEXT,
    fecha_creacion TIMESTAMP,
    usuario_id BIGINT,
    post_id BIGINT
);

-- Comentarios 1, 2 y 3: post 1, usuarios 1, 2 y 3 respectivamente.
INSERT INTO comentarios (contenido, fecha_creacion, usuario_id, post_id)
VALUES ('Excelente introducción para partir con SQL.', '2024-01-11 11:00:00', 1, 1);

INSERT INTO comentarios (contenido, fecha_creacion, usuario_id, post_id)
VALUES ('Muy claro el ejemplo, me sirvió bastante.', '2024-01-12 15:20:00', 2, 1);

INSERT INTO comentarios (contenido, fecha_creacion, usuario_id, post_id)
VALUES ('Gracias por compartir esta guía básica.', '2024-01-13 18:10:00', 3, 1);

-- Comentarios 4 y 5: post 2, usuarios 1 y 2 respectivamente.
INSERT INTO comentarios (contenido, fecha_creacion, usuario_id, post_id)
VALUES ('Ahora entiendo mucho mejor el LEFT JOIN.', '2024-01-16 10:05:00', 1, 2);

INSERT INTO comentarios (contenido, fecha_creacion, usuario_id, post_id)
VALUES ('Muy buena explicación sobre los cruces de tablas.', '2024-01-17 19:40:00', 2, 2);


-- ============================================================================
-- REQUERIMIENTO 2 (1 Punto)
-- Cruza los datos de la tabla usuarios y posts, mostrando las siguientes
-- columnas: nombre y email del usuario junto al título y contenido del post.
-- ============================================================================
SELECT
    usuarios.nombre,
    usuarios.email,
    posts.titulo,
    posts.contenido
FROM usuarios
INNER JOIN posts
    ON usuarios.id = posts.usuario_id;


-- ============================================================================
-- REQUERIMIENTO 3 (1 Punto)
-- Muestra el id, título y contenido de los posts de los administradores.
--   a. El administrador puede ser cualquier id.
-- ============================================================================
SELECT
    posts.id,
    posts.titulo,
    posts.contenido
FROM posts
INNER JOIN usuarios
    ON posts.usuario_id = usuarios.id
WHERE usuarios.rol = 'administrador';


-- ============================================================================
-- REQUERIMIENTO 4 (1 Punto)
-- Cuenta la cantidad de posts de cada usuario.
--   a. La tabla resultante debe mostrar el id e email del usuario junto con
--      la cantidad de posts de cada usuario.
-- ============================================================================
SELECT
    usuarios.id,
    usuarios.email,
    COUNT(posts.id)
FROM usuarios
LEFT JOIN posts
    ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.email;


-- ============================================================================
-- REQUERIMIENTO 5 (1 Punto)
-- Muestra el email del usuario que ha creado más posts.
--   a. Aquí la tabla resultante tiene un único registro y muestra solo el email.
-- ============================================================================
SELECT
    usuarios.email
FROM usuarios
INNER JOIN posts
    ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.email
ORDER BY COUNT(posts.id) DESC
LIMIT 1;


-- ============================================================================
-- REQUERIMIENTO 6 (1 Punto)
-- Muestra la fecha del último post de cada usuario.
-- ============================================================================
SELECT
    usuarios.id,
    usuarios.email,
    MAX(posts.fecha_creacion)
FROM usuarios
INNER JOIN posts
    ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.email;


-- ============================================================================
-- REQUERIMIENTO 7 (1 Punto)
-- Muestra el título y contenido del post (artículo) con más comentarios.
-- ============================================================================
SELECT
    posts.titulo,
    posts.contenido
FROM posts
INNER JOIN comentarios
    ON posts.id = comentarios.post_id
GROUP BY posts.id, posts.titulo, posts.contenido
ORDER BY COUNT(comentarios.id) DESC
LIMIT 1;


-- ============================================================================
-- REQUERIMIENTO 8 (1 Punto)
-- Muestra en una tabla el título de cada post, el contenido de cada post y el
-- contenido de cada comentario asociado a los posts mostrados, junto con el
-- email del usuario que lo escribió.
-- ============================================================================
SELECT
    posts.titulo,
    posts.contenido AS contenido_post,
    comentarios.contenido AS contenido_comentario,
    usuarios.email
FROM posts
INNER JOIN comentarios
    ON posts.id = comentarios.post_id
INNER JOIN usuarios
    ON comentarios.usuario_id = usuarios.id;


-- ============================================================================
-- REQUERIMIENTO 9 (1 Punto)
-- Muestra el contenido del último comentario de cada usuario.
-- ============================================================================
SELECT
    usuarios.email,
    comentarios.contenido
FROM usuarios
INNER JOIN comentarios
    ON usuarios.id = comentarios.usuario_id
WHERE comentarios.fecha_creacion = (
    SELECT MAX(fecha_creacion)
    FROM comentarios
    WHERE usuario_id = usuarios.id
);


-- ============================================================================
-- REQUERIMIENTO 10 (1 Punto)
-- Muestra los emails de los usuarios que no han escrito ningún comentario.
-- ============================================================================
SELECT
    usuarios.email
FROM usuarios
LEFT JOIN comentarios
    ON usuarios.id = comentarios.usuario_id
GROUP BY usuarios.id, usuarios.email
HAVING COUNT(comentarios.id) = 0;
