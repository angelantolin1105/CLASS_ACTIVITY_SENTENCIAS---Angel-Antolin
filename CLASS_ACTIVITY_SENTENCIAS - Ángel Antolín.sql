USE employee_reward;

-- Obtenga todos los empleados.

SELECT * FROM employee;

-- Mostrar el nombre y apellido de todos los empleados.

SELECT first_name, last_name FROM employee;

-- Muestra todos los valores de la columna “Nombre” usando el alias “Nombre del empleado”

SELECT first_name AS Nombre_del_empleado FROM employee;

-- Obtener todos los “Apellido” en minúsculas.

SELECT LOWER(last_name) AS Apellido FROM employee; 

-- Obtener todos los “Apellido” en mayúsculas.

SELECT UPPER(last_name) AS Apellido FROM employee; 

-- Obtenga un “DEPARTAMENTO” único.

SELECT DISTINCT department FROM employee;

-- Obtenga los primeros 4 caracteres de la columna “FIRST_NAME”.

SELECT SUBSTRING(first_name, 1, 4) AS primeras_4_letras
FROM employee;

-- Obtenga la posición de la letra “h” en “John”.

SELECT LOCATE('h', 'John') AS posicion_letra_h;

-- Obtenga todos los valores de la columna “FIRST_NAME” después de eliminar el espacio en blanco a la derecha.

SELECT RTRIM(first_name) AS sin_espacio_a_la_derecha
FROM employee;

-- Obtenga todos los valores de la columna “FIRST_NAME” después de eliminar el espacio en blanco de la izquierda.

SELECT LTRIM(first_name) AS sin_espacio_a_la_izquierA
FROM employee;

-- ¿Cuántos clientes tienen la letra “a” en su nombre y su apellido no?

SELECT COUNT(*) AS a_en_nombre_y_no_en_apellido FROM employee
WHERE first_name LIKE '%a%' AND last_name NOT LIKE '%a%';

-- Empleados cuya fecha de recompensa es anterior a abril de 2019. Se devuelve una tabla con el nombre y el departamento.

SELECT first_name, department
FROM employee, reward
WHERE date_reward < '2019-04-01';

-- Devuelve en orden descendente el salario promedio por departamento, sin decimales.

SELECT department,
       ROUND(AVG(salary), 0) AS avg_salary
FROM employee
GROUP BY department
ORDER BY avg_salary DESC;
