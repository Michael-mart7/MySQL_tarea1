-- Taller: Biblioteca Campus
-- Michael Daniel Martínez Buenahora

-- Parte 1: DDL
-- 1. Crear la base de datos biblioteca_campus y seleccionarla
CREATE DATABASE IF NOT EXISTS biblioteca_campus;
USE biblioteca_campus;

-- 2. Crear las tablas autor y libro con su FK hacia autor
CREATE TABLE IF NOT EXISTS autor (
    id INT NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(60) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS libro (
    id INT NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    genero VARCHAR(60) NOT NULL,
    anio INT NOT NULL,
    id_autor INT NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_libro_autor
        FOREIGN KEY (id_autor)
        REFERENCES autor(id)
) ENGINE=InnoDB;

-- 3. Crear la tabla socio sin PK para luego agregarla con ALTER
CREATE TABLE IF NOT EXISTS socio (
    id INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    programa VARCHAR(100) NOT NULL,
    telefono VARCHAR(10) NOT NULL
) ENGINE=InnoDB;

ALTER TABLE socio ADD PRIMARY KEY (id);

-- 4. Con ALTER TABLE ampliar el campo teléfono para admitir indicativo +57
 ALTER TABLE socio MODIFY telefono VARCHAR(15) NOT NULL;
 
 -- 5. Con ALTER TABLE agregar a libro la columna ejemplares (INT, por defecto 1).
ALTER TABLE libro ADD COLUMN ejemplares INT NOT NULL DEFAULT 1;

-- 6. Crear la tabla prestamo con dos FK
CREATE TABLE IF NOT EXISTS prestamo (
    id INT NOT NULL AUTO_INCREMENT,
    id_libro INT NOT NULL,
    id_socio INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_prestamo_libro
        FOREIGN KEY (id_libro)
        REFERENCES libro(id),
    CONSTRAINT fk_prestamo_socio
        FOREIGN KEY (id_socio)
        REFERENCES socio(id)
) ENGINE=InnoDB;

-- Parte 2: DML
-- 1. Insertar 5 autores, 9 libros, 6 socios y 12 préstamos (ver datos en el script).
-- Tabla autor
INSERT INTO autor (nombre, nacionalidad)
VALUES
('Mario Vargas Llosa', 'Peruana'),
('Julio Cortazar', 'Argentina'),
('Gabriel Garcia Marquez', 'Colombiana'),
('Isabel Allende', 'Chilena'),
('Andrew Tanenbaum', 'Estadounidense');
-- Tabla Libro
INSERT INTO libro (id, titulo, genero, anio, id_autor, ejemplares)
VALUES
(101, 'La ciudad y los perros', 'Novela', 1962, 1, 1),
(102, 'Rayuela', 'Novela', 1963, 2, 1),
(103, 'Cien anos de soledad', 'Novela', 1967, 3, 3),
(104, 'La casa de los espiritus', 'Novela', 1982, 4, 3),
(105, 'El amor en los tiempos del colera', 'Novela', 1985, 3, 1),
(106, 'Paula', 'Novela', 1994, 4, 1),
(107, 'La tia Julia y el escribidor', 'Novela', 1980, 1, 2),
(108, 'Fundamentos de tecnologia', 'Tecnología', 2018, 5, 4),
(109, 'Introduccion a la tecnologia digital', 'Tecnología', 2020, 5, 2);
-- Tabla Socio
INSERT INTO socio (id, nombre, programa, telefono)
VALUES
(1, 'Carlos', 'Ingenieria de Sistemas', '3001234567'),
(2, 'Laura', 'Administracion', '3101234567'),
(3, 'Maria', 'Contaduria', '3201234567'),
(4, 'Jorge', 'Ingenieria de Sistemas', '3186665544'),
(5, 'Ana', 'Diseno Grafico', '3151234567'),
(6, 'Andres', 'Ingenieria Industrial', '3121234567');
-- Tabla Prestamo
INSERT INTO prestamo
(id_libro, id_socio, fecha_prestamo, fecha_devolucion)
VALUES
(101, 2, '2026-11-01', '2026-11-10'),
(102, 3, '2026-11-02', '2026-11-11'),
(104, 4, '2026-11-03', NULL),
(105, 5, '2026-11-04', '2026-11-12'),
(102, 1, '2026-11-05', NULL),
(106, 2, '2026-11-06', '2026-11-13'),
(107, 3, '2026-11-07', '2026-11-14'),
(108, 4, '2026-11-08', NULL),
(109, 5, '2026-11-09', NULL),
(103, 6, '2026-11-10', '2026-11-15'),
(104, 2, '2026-11-11', NULL),
(101, 6, '2026-11-12', '2026-11-15');

-- 2. Realizar devolución de carlos por "Rayuela" el 2026-11-16: actualizando el préstamo 5
UPDATE prestamo SET fecha_devolucion = '2026-11-16' WHERE id = 5;
select * from prestamo where id = 5;

-- 3. Registrar a jorge su telefono +573186665544
UPDATE socio SET telefono = '+573186665544' WHERE id = 4;

-- 4. actualizar cantidad de liberos de tecnología, uno más cada uno
UPDATE libro SET ejemplares = ejemplares + 1 WHERE genero = 'Tecnología';

-- 5. Eliminar primero los prestamos de Andres y luego el socio, explicar la importancia del orden
DELETE FROM prestamo WHERE id_socio = 6;
DELETE FROM socio WHERE id = 6;
-- Se realizó en ese orden dado que prestamo.id_socio es FK que referencia socio.id,
-- Al intentar eliminar primero a Andrés, se impediría porque aún existen préstamos que apuntan hacia él
-- Es lo que MySQL nos hace ver como integridad referencial

-- Parte 3: DQL
-- Q1. Libros publicados antes de 1980, del más antiguo al más reciente.
SELECT * FROM libro WHERE anio < 1980 ORDER BY anio ASC;

-- Q2. Novelas publicadas en 1980 o después.
SELECT * FROM libro WHERE genero = 'Novela' AND anio >= 1980;

-- Q3. Libros que no son novelas o que tienen 3 ejemplares o más.
SELECT * FROM libro WHERE NOT genero = 'Novela' OR ejemplares >= 3;

-- Q4. Préstamos pendientes por devolver.
SELECT * FROM prestamo WHERE fecha_devolucion IS NULL;
-- Se valida con NULL debido a que los libros no devueltos tienen valor NULL en fecha_devolucion









