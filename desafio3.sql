

CREATE DATABASE desafio3_david_palacios_666;


-- 1. setup

CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  email VARCHAR(100),
  nombre VARCHAR(50),
  apellido VARCHAR(50),
  rol VARCHAR(20)
);

CREATE TABLE posts (
  id SERIAL PRIMARY KEY,
  titulo VARCHAR(100),
  contenido TEXT,
  fecha_creacion TIMESTAMP,
  fecha_actualizacion TIMESTAMP,
  destacado BOOLEAN,
  usuario_id BIGINT
);

CREATE TABLE comentarios (
  id SERIAL PRIMARY KEY,
  contenido TEXT,
  fecha_creacion TIMESTAMP,
  usuario_id BIGINT,
  post_id BIGINT
);

INSERT INTO usuarios (email, nombre, apellido, rol) VALUES
('admin@mail.com', 'Camila', 'Rojas', 'administrador'),
('juan@mail.com', 'Juan', 'Perez', 'usuario'),
('maria@mail.com', 'Maria', 'Gonzalez', 'usuario'),
('pedro@mail.com', 'Pedro', 'Soto', 'usuario'),
('ana@mail.com', 'Ana', 'Munoz', 'usuario');

INSERT INTO posts (titulo, contenido, fecha_creacion, fecha_actualizacion, destacado, usuario_id) VALUES
('Primer post', 'contenido del primer post', '2026-01-10 10:00:00', '2026-01-10 10:00:00', true, 1),
('Segundo post', 'contenido del segundo post', '2026-01-15 12:30:00', '2026-01-16 09:00:00', false, 1),
('Post de Juan', 'contenido del post de Juan', '2026-02-01 08:15:00', '2026-02-01 08:15:00', true, 2),
('Otro post de Juan', 'contenido de otro post de Juan', '2026-02-10 18:45:00', '2026-02-11 10:00:00', false, 2),
('Post sin usuario', 'este post no tiene usuario', '2026-03-05 14:20:00', '2026-03-05 14:20:00', false, NULL);

INSERT INTO comentarios (contenido, fecha_creacion, usuario_id, post_id) VALUES
('comentario 1', '2026-01-10 11:00:00', 1, 1),
('comentario 2', '2026-01-10 12:00:00', 2, 1),
('comentario 3', '2026-01-11 09:30:00', 3, 1),
('comentario 4', '2026-01-15 13:00:00', 1, 2),
('comentario 5', '2026-01-16 15:45:00', 2, 2);

-- 2. nombre y email del usuario con titulo y contenido del post
SELECT usuarios.nombre, usuarios.email, posts.titulo, posts.contenido
FROM usuarios
INNER JOIN posts ON usuarios.id = posts.usuario_id;

-- 3. posts de los administradores
SELECT posts.id, posts.titulo, posts.contenido
FROM posts
INNER JOIN usuarios ON usuarios.id = posts.usuario_id
WHERE usuarios.rol = 'administrador';

-- 4. cantidad de posts por usuario
-- uso left join para que salgan tambien los que tienen 0 posts
SELECT usuarios.id, usuarios.email, COUNT(posts.id) AS cantidad_posts
FROM usuarios
LEFT JOIN posts ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.email;

-- 5. email del usuario con mas posts
SELECT usuarios.email
FROM usuarios
INNER JOIN posts ON usuarios.id = posts.usuario_id
GROUP BY usuarios.email
ORDER BY COUNT(posts.id) DESC
LIMIT 1;

-- 6. fecha del ultimo post de cada usuario
SELECT usuarios.id, usuarios.email, MAX(posts.fecha_creacion) AS ultimo_post
FROM usuarios
LEFT JOIN posts ON usuarios.id = posts.usuario_id
GROUP BY usuarios.id, usuarios.email;

-- 7. post con mas comentarios
SELECT posts.titulo, posts.contenido
FROM posts
INNER JOIN comentarios ON posts.id = comentarios.post_id
GROUP BY posts.id, posts.titulo, posts.contenido
ORDER BY COUNT(comentarios.id) DESC
LIMIT 1;

-- 8. titulo y contenido del post, contenido del comentario y email de quien comento
SELECT posts.titulo, posts.contenido AS contenido_post, comentarios.contenido AS contenido_comentario, usuarios.email
FROM posts
INNER JOIN comentarios ON posts.id = comentarios.post_id
INNER JOIN usuarios ON usuarios.id = comentarios.usuario_id;

-- 9. ultimo comentario de cada usuario
SELECT comentarios.usuario_id, comentarios.contenido
FROM comentarios
WHERE comentarios.fecha_creacion = (
  SELECT MAX(c.fecha_creacion)
  FROM comentarios c
  WHERE c.usuario_id = comentarios.usuario_id
);

-- 10. usuarios que no han comentado
SELECT usuarios.email
FROM usuarios
LEFT JOIN comentarios ON usuarios.id = comentarios.usuario_id
GROUP BY usuarios.id, usuarios.email
HAVING COUNT(comentarios.id) = 0;
