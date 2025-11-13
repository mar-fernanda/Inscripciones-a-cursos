CREATE DATABASE IF NOT EXISTS inscripciones_cursos;
USE inscripciones_cursos;

CREATE TABLE IF NOT EXISTS estudiantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    edad INT
);

CREATE TABLE IF NOT EXISTS cursos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    duracion VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS inscripciones (
    id_estudiante INT,
    id_curso INT,
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id) ON DELETE CASCADE,
    FOREIGN KEY (id_curso) REFERENCES cursos(id) ON DELETE CASCADE
);

INSERT INTO estudiantes (nombre, edad) VALUES
('Jorge Oses', 36),
('Chelsea Oses', 42),
('Yuri Oses', 29),
('Arale Oses', 25),
('Tadeo Oses', 18);

INSERT INTO cursos (nombre, duracion) VALUES
('Programación en Java', '3 meses'),
('Bases de Datos', '2 meses'),
('Desarrollo Web', '4 meses'),
('Ciberseguridad', '3 meses');

INSERT INTO inscripciones VALUES (1, 1);
INSERT INTO inscripciones VALUES (1, 2);

INSERT INTO inscripciones VALUES (2, 3);
INSERT INTO inscripciones VALUES (2, 1);

INSERT INTO inscripciones VALUES (3, 4);
INSERT INTO inscripciones VALUES (3, 2);

-- Carlos inscrito en Java y Desarrollo Web
INSERT INTO inscripciones VALUES (4, 1);
INSERT INTO inscripciones VALUES (4, 3);

SELECT e.nombre AS estudiante, c.nombre AS curso
FROM estudiantes e
JOIN inscripciones i ON e.id = i.id_estudiante
JOIN cursos c ON c.id = i.id_curso;

SELECT e.nombre AS estudiante
FROM estudiantes e
JOIN inscripciones i ON e.id = i.id_estudiante
JOIN cursos c ON c.id = i.id_curso
WHERE c.nombre = 'Bases de Datos';

SELECT c.nombre AS curso
FROM cursos c
JOIN inscripciones i ON c.id = i.id_curso
JOIN estudiantes e ON e.id = i.id_estudiante
WHERE e.nombre = 'Jorge Oses';

SELECT c.nombre AS curso, COUNT(i.id_estudiante) AS total_estudiantes
FROM cursos c
LEFT JOIN inscripciones i ON c.id = i.id_curso
GROUP BY c.id, c.nombre;

SELECT e.nombre AS estudiante
FROM estudiantes e
LEFT JOIN inscripciones i ON e.id = i.id_estudiante
WHERE i.id_estudiante IS NULL;