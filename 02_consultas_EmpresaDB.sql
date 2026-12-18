-- ============================================================================
-- TALLER PRÁCTICO: CONSULTAS SQL (NIVELES 3 A 6)
-- Base de datos: EmpresaDB
-- Motor: MySQL 8.x
-- ============================================================================

USE EmpresaDB;

-- ============================================================================
-- NIVEL 3. FUNCIONES DE AGREGACIÓN
-- ============================================================================

-- Ejercicio 1: Aquí calculo el salario promedio de todos los empleados.
SELECT 
    ROUND(AVG(Salario), 2) AS SalarioPromedioEmpresa
FROM Empleado;

-- Ejercicio 2: Aquí obtengo el salario más alto y el salario más bajo de la empresa.
SELECT 
    MAX(Salario) AS SalarioMasAlto,
    MIN(Salario) AS SalarioMasBajo
FROM Empleado;

-- Ejercicio 3: Contando el número total de empleados registrados.
SELECT 
    COUNT(EmpID) AS TotalEmpleados
FROM Empleado;

-- Ejercicio 4: Aquí calculo la suma de todos los salarios de la empresa.
SELECT 
    SUM(Salario) AS SumaTotalSalarios
FROM Empleado;

-- Ejercicio 5: Determinando la edad promedio de los empleados.
SELECT 
    ROUND(AVG(Edad), 2) AS EdadPromedioEmpleados
FROM Empleado;


-- ============================================================================
-- NIVEL 4. GROUP BY Y HAVING
-- ============================================================================

-- Ejercicio 6: Determinando cuántos empleados tiene cada departamento.
SELECT 
    d.NombreDepto AS Departamento,
    COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Ejercicio 7: Calculando el salario promedio de cada departamento.
SELECT 
    d.NombreDepto AS Departamento,
    ROUND(AVG(e.Salario), 2) AS SalarioPromedio
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Ejercicio 8: Mostrando los departamentos cuya cantidad de empleados sea superior a 3.
SELECT 
    d.NombreDepto AS Departamento,
    COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) > 3;

-- Ejercicio 9: Mostrando los departamentos cuyo salario promedio sea superior a $4.000.000.
SELECT 
    d.NombreDepto AS Departamento,
    ROUND(AVG(e.Salario), 2) AS SalarioPromedio
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING AVG(e.Salario) > 4000000;

-- Ejercicio 10: Aquí identifico el salario máximo registrado en cada departamento.
SELECT 
    d.NombreDepto AS Departamento,
    MAX(e.Salario) AS SalarioMaximo
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;


-- ============================================================================
-- NIVEL 5. CONSULTAS JOIN
-- ============================================================================

-- Ejercicio 11: Mostrando el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT 
    e.Nombre,
    e.Apellido,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID;

-- Ejercicio 12: Aquí consulto los empleados que pertenecen al departamento de Tecnología.
SELECT 
    e.EmpID,
    e.Nombre,
    e.Apellido,
    e.Edad,
    e.Salario,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- Ejercicio 13: Mostrando el nombre de cada departamento y la cantidad de empleados asociados.
SELECT 
    d.NombreDepto AS Departamento,
    COUNT(e.EmpID) AS EmpleadosAsociados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Ejercicio 14: Aquí consulto los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT 
    e.EmpID,
    e.Nombre,
    e.Apellido,
    d.NombreDepto AS Departamento,
    d.Ubicacion
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%';

-- Ejercicio 15: Mostrando el nombre del departamento, el nombre completo del empleado y su salario,
-- ordenando los resultados por departamento y salario de mayor a menor.
SELECT 
    d.NombreDepto AS Departamento,
    CONCAT(e.Nombre, ' ', e.Apellido) AS NombreCompleto,
    e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;


-- ============================================================================
-- NIVEL 6. SUBCONSULTAS
-- ============================================================================

-- Ejercicio 16: Aquí consulto los empleados que tienen un salario superior al salario promedio de la empresa.
SELECT 
    EmpID,
    Nombre,
    Apellido,
    Salario
FROM Empleado
WHERE Salario > (
    SELECT AVG(Salario) 
    FROM Empleado
);

-- Ejercicio 17: Aquí identifico los empleados que reciben el salario más alto de toda la empresa.
SELECT 
    EmpID,
    Nombre,
    Apellido,
    Salario
FROM Empleado
WHERE Salario = (
    SELECT MAX(Salario) 
    FROM Empleado
);

-- Ejercicio 18: Aquí consulto los empleados cuyo salario sea superior al salario promedio de su respectivo departamento.
SELECT 
    e.EmpID,
    e.Nombre,
    e.Apellido,
    e.Salario,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE e.Salario > (
    SELECT AVG(e2.Salario)
    FROM Empleado e2
    WHERE e2.DeptID = e.DeptID
);

-- Ejercicio 19: Aquí identifico el departamento que tiene el mayor número de empleados.
SELECT 
    d.DeptID,
    d.NombreDepto AS Departamento,
    COUNT(e.EmpID) AS TotalEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) = (
    SELECT MAX(Conteo)
    FROM (
        SELECT COUNT(EmpID) AS Conteo
        FROM Empleado
        GROUP BY DeptID
    ) AS SubconsultaConteos
);
