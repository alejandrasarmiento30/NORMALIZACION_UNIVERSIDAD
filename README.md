# Normalización de Base de Datos: Universidad (1FN a 4FN)

Este repositorio contiene el diseño relacional normalizado a partir de la tabla monolítica `Universidad`, desarrollado de forma progresiva desde la Primera Forma Normal (**1FN**) hasta la Cuarta Forma Normal (**4FN**), junto con su diagrama Entidad-Relación en MySQL Workbench y sus sentencias DDL.

## Estructura del Repositorio

* `APLICACION_NORMALIZACION_UNIVERSIDAD.docx`: Documento de soporte con el desarrollo detallado del taller de normalización.
* `CUATRO_NORMALIZACIONES_UNIVERSIDAD.sql`: Script DDL en MySQL con las bases de datos y tablas creadas en cada etapa (`universidad_fn1`, `universidad_fn2`, `universidad_fn3` y `universidad_fn4`).
* `DIAGRAMA_UNIVERSIDAD.mwb`: Archivo fuente de MySQL Workbench con el diagrama Entidad-Relación (`universidad_fn4`), sus entidades, claves (`PK` / `FK`) y cardinalidades.
* `README.md`: Documentación con la explicación de las acciones aplicadas en cada forma normal y el resumen del proyecto.

---

## Proceso de Normalización Aplicado

### Estado Inicial: Tabla sin normalizar (`Universidad`)
La tabla original concentra en una sola estructura toda la información de estudiantes, cursos, profesores y departamentos sin clave primaria definida, provocando repetición de datos y anomalías de inserción, actualización y eliminación:

* `EstudianteID`, `NombreEstudiante`, `CursoID`, `NombreCurso`, `ProfesorID`, `NombreProfesor`, `Departamento`.

---

### 1. Primera Forma Normal (1FN)
**Base de datos / Tabla:** `universidad_fn1` -> `Universidad_1FN`

**Acciones tomadas:**
* **Valores atómicos:** Se dividieron los campos compuestos de nombres completos (`NombreEstudiante` y `NombreProfesor`) en columnas independientes (`NombreEstudiante`, `ApellidoEstudiante`, `NombreProfesor`, `ApellidoProfesor`).
* **Clave primaria y nulabilidad:** Se añadieron restricciones `NOT NULL` y se definió la clave primaria compuesta `PRIMARY KEY (EstudianteID, CursoID, ProfesorID)` para identificar cada fila de forma única y evitar duplicados.

---

### 2. Segunda Forma Normal (2FN)
**Base de datos:** `universidad_fn2`

**Acciones tomadas:**
* Se eliminaron las **dependencias parciales** (atributos que dependían solo de una parte de la clave primaria compuesta), separando las entidades principales en sus propias tablas:
  * `estudiantes` (`estudiante_id`, `nombre`, `apellido`): atributos dependientes únicamente de `estudiante_id`.
  * `cursos` (`curso_id`, `nombre_curso`): atributo dependiente únicamente de `curso_id`.
  * `profesores` (`profesor_id`, `nombre`, `apellido`): atributos dependientes únicamente de `profesor_id`.
* Se creó la tabla `asignacion_academica_2fn` con clave primaria compuesta `(estudiante_id, curso_id, profesor_id)` y claves foráneas (`fk_2fn_est`, `fk_2fn_cur`, `fk_2fn_prof`).

---

### 3. Tercera Forma Normal (3FN)
**Base de datos:** `universidad_fn3`

**Acciones tomadas:**
* Se eliminaron las **dependencias transitivas** (atributos no clave que dependen de otro atributo no clave).
* El atributo `departamento` se extrajo a la tabla `departamentos` (`departamento_id` con `AUTO_INCREMENT` y `nombre_departamento` con restricción `UNIQUE`).
* Se agregó la columna `departamento_id` en la tabla `profesores` con la clave foránea `fk_3fn_depto` referenciando a `departamentos(departamento_id)`.
* Se retiró `departamento` de `asignacion_academica_3fn`, conservando únicamente las claves foráneas de la asignación académica.

---

### 4. Cuarta Forma Normal (4FN)
**Base de datos:** `universidad_fn4`

**Acciones tomadas:**
* Se eliminaron las **dependencias multivaluadas independientes** (relaciones muchos a muchos independientes entre sí que generarían combinaciones redundantes o producto cartesiano si se mantienen en una misma tabla).
* Se consolidó la estructura final en 6 tablas relacionadas:
  * `departamentos` (`departamento_id`, `nombre_departamento`)
  * `profesores` (`profesor_id`, `nombre`, `apellido`, `departamento_id` con `ON UPDATE CASCADE` y `ON DELETE RESTRICT`)
  * `estudiantes` (`estudiante_id`, `nombre`, `apellido`)
  * `cursos` (`curso_id`, `nombre_curso`)
  * `inscripciones` (`estudiante_id`, `curso_id`, `fecha_inscripcion`): separa la relación de matrícula de estudiantes en cursos (`ON UPDATE CASCADE`, `ON DELETE CASCADE`).
  * `curso_profesor` (`curso_id`, `profesor_id`): separa la asignación de docentes a cursos (`ON UPDATE CASCADE`, `ON DELETE CASCADE`).
 
## Resumen Final

A través de la aplicación progresiva de las cuatro formas normales (**1FN** a **4FN**), la tabla original `Universidad` evolucionó hacia un modelo relacional sólido y escalable (`universidad_fn4`):

* **1FN:** Se logró la atomicidad de los datos separando nombres y apellidos, y se estableció una clave primaria compuesta para garantizar registros únicos.
* **2FN:** Se eliminaron las dependencias parciales aislando las entidades principales (`estudiantes`, `cursos` y `profesores`) en tablas independientes.
* **3FN:** Se resolvieron las dependencias transitivas extrayendo el catálogo de `departamentos` y vinculándolo mediante clave foránea a los docentes.
* **4FN:** Se eliminaron las dependencias multivaluadas independientes separando las relaciones muchos a muchos en `inscripciones` (estudiantes-cursos) y `curso_profesor` (docentes-cursos).


