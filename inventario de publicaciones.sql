
CREATE DATABASE cr_herrera;

USE cr_herrera;

CREATE TABLE categoria (
	   id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	   nombre_categoria VARCHAR(100) NOT NULL
);


CREATE TABLE publicaciones (
	   id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
       categoria_id INT NOT NULL,
       titulo VARCHAR(100) UNIQUE NOT NULL,
       mes Enum('Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre') NOT NULL,
       anio_publicacion YEAR NOT NULL,
	   recibidas INT NOT NULL,
	   cantidad_actual INT GENERATED ALWAYS AS (recibidas - cantidad_salida) STORED,
	   cantidad_salida INT NOT NULL,
       fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       FOREIGN KEY (categoria_id) REFERENCES categoria(id)
	   ON DELETE CASCADE
);

INSERT INTO categoria(nombre_categoria) VALUES
("Libros"),
("Folletos"),
("Tratados"),
("Despertad"),
("Atalayas para el publico");

INSERT INTO publicaciones (categoria_id, titulo, anio, mes, recibidas, cantidad_salida) VALUES
(1, 'Hábitos de Éxito', 2025, 'Enero', 120, 20),
(2, 'Motivación Diaria', 2025, 'Enero', 80, 10),
(3, 'Mindfulness y Atención Plena', 2025, 'Febrero', 50, 5),
(4, 'Inteligencia Emocional', 2025, 'Febrero', 100, 15),
(5, 'Productividad Máxima', 2025, 'Marzo', 60, 8),
(1, 'Gestión del Tiempo', 2025, 'Marzo', 90, 12),
(2, 'Resiliencia Personal', 2025, 'Abril', 75, 10),
(3, 'Comunicación Asertiva', 2025, 'Abril', 55, 5),
(4, 'Mentalidad Positiva', 2025, 'Mayo', 100, 20),
(5, 'Autoconocimiento Profundo', 2025, 'Mayo', 65, 7),
(1, 'Liderazgo Inspirador', 2025, 'Junio', 130, 25),
(2, 'Equilibrio Vida-Trabajo', 2025, 'Junio', 85, 10),
(3, 'Creatividad e Innovación', 2025, 'Julio', 60, 6),
(4, 'Toma de Decisiones', 2025, 'Julio', 110, 15),
(5, 'Gestión del Estrés', 2025, 'Agosto', 70, 10),
(1, 'Confianza en Uno Mismo', 2025, 'Agosto', 95, 12),
(2, 'Motivación y Propósito', 2025, 'Septiembre', 80, 8),
(3, 'Habilidades Sociales', 2025, 'Septiembre', 50, 5),
(4, 'Autodisciplina', 2025, 'Octubre', 120, 20),
(5, 'Mindset de Crecimiento', 2025, 'Octubre', 65, 7),
(1, 'Metas y Objetivos', 2025, 'Noviembre', 100, 15),
(2, 'Inteligencia Financiera', 2025, 'Noviembre', 75, 10),
(3, 'Aprendizaje Continuo', 2025, 'Diciembre', 55, 5),
(4, 'Empoderamiento Personal', 2025, 'Diciembre', 105, 12),
(5, 'Coaching para la Vida', 2025, 'Enero', 60, 6),
(1, 'Mindfulness Avanzado', 2025, 'Febrero', 115, 18),
(2, 'Desarrollo de Talento', 2025, 'Febrero', 85, 10),
(3, 'Hábito de la Lectura', 2025, 'Marzo', 50, 5),
(4, 'Autoliderazgo', 2025, 'Marzo', 95, 12),
(5, 'Bienestar Integral', 2025, 'Abril', 65, 7),
(1, 'Gestión de Proyectos Personales', 2025, 'Abril', 120, 20),
(2, 'Equilibrio Emocional', 2025, 'Mayo', 80, 10),
(3, 'Optimización de Hábitos', 2025, 'Mayo', 55, 5),
(4, 'Comunicación Efectiva', 2025, 'Junio', 100, 15),
(5, 'Motivación Constante', 2025, 'Junio', 70, 8),
(1, 'Automejoramiento Diario', 2025, 'Julio', 130, 25),
(2, 'Mentalidad de Abundancia', 2025, 'Julio', 85, 10),
(3, 'Habilidades de Liderazgo', 2025, 'Agosto', 60, 6),
(4, 'Crecimiento Personal', 2025, 'Agosto', 110, 15),
(5, 'Empatía y Relaciones', 2025, 'Septiembre', 75, 9);