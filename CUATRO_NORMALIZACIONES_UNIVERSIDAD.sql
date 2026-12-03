
CREATE DATABASE IF NOT EXISTS universidad_fn1;
CREATE DATABASE IF NOT EXISTS universidad_fn1;
USE universidad_fn1;

-- tabla inicial, sin normalizar 
CREATE TABLE Universidad (
    EstudianteID int,
    NombreEstudiante varchar(100),
    CursoID int,
    NombreCurso varchar(100),
    ProfesorID int,
    NombreProfesor varchar(100),
    Departamento varchar(100)
);

-- primera forma normal FN1
CREATE TABLE Universidad_1FN (
    EstudianteID INT NOT NULL,
    NombreEstudiante VARCHAR(50) NOT NULL,
    ApellidoEstudiante VARCHAR(50) NOT NULL,
    CursoID INT NOT NULL,
    NombreCurso VARCHAR(100) NOT NULL,
    ProfesorID INT NOT NULL,
    NombreProfesor VARCHAR(50) NOT NULL,
    ApellidoProfesor VARCHAR(50) NOT NULL,
    Departamento VARCHAR(100) NOT NULL,
    PRIMARY KEY (EstudianteID, CursoID, ProfesorID)
) ENGINE=InnoDB;


-- FN2: Eliminación de dependencias parciales

CREATE DATABASE IF NOT EXISTS universidad_fn2;
USE universidad_fn2;

CREATE TABLE estudiantes (
    estudiante_id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE cursos (
    curso_id INT PRIMARY KEY,
    nombre_curso VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE profesores (
    profesor_id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE asignacion_academica_2fn (
    estudiante_id INT NOT NULL,
    curso_id INT NOT NULL,
    profesor_id INT NOT NULL,
    departamento VARCHAR(100) NOT NULL,
    PRIMARY KEY (estudiante_id, curso_id, profesor_id),
    CONSTRAINT fk_2fn_est FOREIGN KEY (estudiante_id) 
    REFERENCES estudiantes(estudiante_id),
    CONSTRAINT fk_2fn_cur FOREIGN KEY (curso_id) 
    REFERENCES cursos(curso_id),
    CONSTRAINT fk_2fn_prof FOREIGN KEY (profesor_id) 
    REFERENCES profesores(profesor_id)
) ENGINE=InnoDB;

-- FN3: Eliminación de dependencias transitivas
CREATE DATABASE IF NOT EXISTS universidad_fn3;
USE universidad_fn3;

CREATE TABLE departamentos (
    departamento_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE estudiantes (
    estudiante_id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE cursos (
    curso_id INT PRIMARY KEY,
    nombre_curso VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE profesores (
    profesor_id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    departamento_id INT NOT NULL,
    CONSTRAINT fk_3fn_depto FOREIGN KEY (departamento_id) 
    REFERENCES departamentos(departamento_id)
) ENGINE=InnoDB;

CREATE TABLE asignacion_academica_3fn (
    estudiante_id INT NOT NULL,
    curso_id INT NOT NULL,
    profesor_id INT NOT NULL,
    PRIMARY KEY (estudiante_id, curso_id, profesor_id),
    CONSTRAINT fk_3fn_est FOREIGN KEY (estudiante_id) 
    REFERENCES estudiantes(estudiante_id),
    CONSTRAINT fk_3fn_cur FOREIGN KEY (curso_id) 
    REFERENCES cursos(curso_id),
    CONSTRAINT fk_3fn_prof FOREIGN KEY (profesor_id) 
    REFERENCES profesores(profesor_id)
) ENGINE=InnoDB;

-- FN4: Eliminación de dependencias 
-- multivaluadas independientes
CREATE DATABASE IF NOT EXISTS universidad_fn4;
USE universidad_fn4;

CREATE TABLE departamentos (
    departamento_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE estudiantes (
    estudiante_id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE cursos (
    curso_id INT PRIMARY KEY,
    nombre_curso VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE profesores (
    profesor_id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    departamento_id INT NOT NULL,
    CONSTRAINT fk_4fn_depto
        FOREIGN KEY (departamento_id)
        REFERENCES departamentos(departamento_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE inscripciones (
    estudiante_id INT NOT NULL,
    curso_id INT NOT NULL,
    fecha_inscripcion DATE NOT NULL DEFAULT (CURRENT_DATE),
    PRIMARY KEY (estudiante_id, curso_id),
    CONSTRAINT fk_4fn_insc_est
        FOREIGN KEY (estudiante_id)
        REFERENCES estudiantes(estudiante_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_4fn_insc_cur
        FOREIGN KEY (curso_id)
        REFERENCES cursos(curso_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE curso_profesor (
    curso_id INT NOT NULL,
    profesor_id INT NOT NULL,
    PRIMARY KEY (curso_id, profesor_id),
    CONSTRAINT fk_4fn_cp_cur
        FOREIGN KEY (curso_id)
        REFERENCES cursos(curso_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_4fn_cp_prof
        FOREIGN KEY (profesor_id)
        REFERENCES profesores(profesor_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;
