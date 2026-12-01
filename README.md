# Base de Datos de Empleados

Este proyecto es un reto de nivel principiante en MySQL para practicar el diseño de bases de datos relacionales. El script `Reto_empresa_empleados.sql` crea la base de datos `empresa_empleados`, define sus tablas, inserta datos de prueba y realiza dos consultas `SELECT` básicas (una de ellas usando `INNER JOIN`).

## Estructura de la base de datos

La base de datos está compuesta por dos tablas conectadas mediante una relación **uno a muchos (1:N)**, donde un departamento puede tener varios empleados, pero cada empleado pertenece a un único departamento.

- **`Departamentos`**
  - `ID_Departamento` (PK): identificador único del departamento.
  - `Nombre_Departamento`: nombre del área de la empresa.

- **`Empleados`**
  - `ID_Empleado` (PK): identificador único del empleado.
  - `Nombre_Empleado`: nombre completo del trabajador.
  - `Cargo`: puesto que desempeña.
  - `Salario`: sueldo del empleado.
  - `ID_Departamento` (FK): clave foránea que referencia a `Departamentos(ID_Departamento)`.

## Normalización (3FN)

El diseño cumple con la **Tercera Forma Normal (3FN)** porque cada tabla representa una única entidad y todos sus campos dependen únicamente de su clave primaria. Al separar `Departamentos` en su propia tabla en lugar de escribir el nombre del departamento directamente dentro de `Empleados`, se evita repetir texto innecesariamente y se eliminan dependencias transitivas (datos que dependen de otro atributo no clave).

## Diagrama Entidad-Relación

![Diagrama Entidad-Relación](./Diagrama.jpeg)

## Cómo ejecutar el proyecto

1. Abre **MySQL Workbench** (o un editor SQL online como **DB Fiddle** o **OneCompiler** seleccionando el motor MySQL).
2. Abre o copia el contenido completo del archivo `Reto_empresa_empleados.sql` en el editor de consultas.
3. Ejecuta todo el script para crear la base de datos `empresa_empleados`, cargar las tablas con los registros de ejemplo y ver el resultado de las dos consultas `SELECT`.
