-- ============================================================
-- EJERCICIO: DEPARTAMENTOS Y EMPLEADOS
-- Motor: MySQL 8.x
-- Modelo: Departamento (1) -------- (N) Empleado
-- ============================================================

-- 1. CREAR Y SELECCIONAR LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS EmpresaDB;

USE EmpresaDB;

-- 2. ELIMINAR TABLAS SI YA EXISTEN (permite ejecutar el script de nuevo)
DROP TABLE IF EXISTS Empleado;
DROP TABLE IF EXISTS Departamento;

-- 3. CREAR TABLA DEPARTAMENTO
CREATE TABLE Departamento (
    DeptID       INT          NOT NULL,
    NombreDepto  VARCHAR(80)  NOT NULL,
    Ubicacion    VARCHAR(100) NOT NULL,
    CONSTRAINT PK_Departamento PRIMARY KEY (DeptID),
    CONSTRAINT UQ_Departamento_Nombre UNIQUE (NombreDepto)
);

-- 4. CREAR TABLA EMPLEADO
CREATE TABLE Empleado (
    EmpID    INT           NOT NULL,
    Nombre   VARCHAR(60)   NOT NULL,
    Apellido VARCHAR(60)   NOT NULL,
    Edad     TINYINT UNSIGNED NOT NULL,
    Salario  DECIMAL(12,2) NOT NULL,
    DeptID   INT           NOT NULL,
    CONSTRAINT PK_Empleado PRIMARY KEY (EmpID),
    CONSTRAINT FK_Empleado_Departamento
        FOREIGN KEY (DeptID)
        REFERENCES Departamento (DeptID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT CK_Empleado_Edad CHECK (Edad BETWEEN 18 AND 100),
    CONSTRAINT CK_Empleado_Salario CHECK (Salario >= 0),
    INDEX IX_Empleado_DeptID (DeptID)
);

-- 5. INSERTAR DATOS EN DEPARTAMENTO
INSERT INTO Departamento (DeptID, NombreDepto, Ubicacion) VALUES
(1, 'Recursos Humanos', 'Piso 2 - Edificio principal'),
(2, 'Tecnologia',       'Piso 3 - Edificio principal'),
(3, 'Finanzas',         'Piso 2 - Edificio principal'),
(4, 'Mercadeo',         'Piso 1 - Edificio principal'),
(5, 'Ventas',           'Sede comercial'),
(6, 'Operaciones',      'Centro logistico');

-- 6. INSERTAR DATOS EN EMPLEADO
INSERT INTO Empleado (EmpID, Nombre, Apellido, Edad, Salario, DeptID) VALUES
(101, 'Laura',    'Gomez',      29, 3200000.00, 1),
(102, 'Carlos',   'Ramirez',    35, 4500000.00, 2),
(103, 'Andres',   'Martinez',   27, 3800000.00, 2),
(104, 'Diana',    'Torres',     41, 5200000.00, 3),
(105, 'Sofia',    'Herrera',    31, 4100000.00, 4),
(106, 'Miguel',   'Castro',     38, 3600000.00, 5),
(107, 'Valentina','Rojas',      26, 3000000.00, 1),
(108, 'Jorge',    'Moreno',     45, 6100000.00, 2),
(109, 'Camila',   'Diaz',       33, 4700000.00, 3),
(110, 'Felipe',   'Ortiz',      24, 2800000.00, 4),
(111, 'Natalia',  'Vargas',     37, 3900000.00, 5),
(112, 'Daniel',   'Silva',      30, 3400000.00, 6),
(113, 'Paula',    'Mendoza',    28, 3300000.00, 1),
(114, 'Ricardo',  'Acosta',     50, 7200000.00, 3),
(115, 'Mariana',  'Pineda',     32, 4400000.00, 4),
(116, 'Sebastian','Navarro',    22, 2500000.00, 6),
(117, 'Gabriela', 'Leon',       39, 5300000.00, 2),
(118, 'Esteban',  'Cortes',     34, 4200000.00, 5),
(119, 'Isabella', 'Reyes',      25, 3100000.00, 6),
(120, 'Oscar',    'Fuentes',    43, 4900000.00, 5);

-- 7. CONSULTAS DE VERIFICACION INICIAL
SELECT * FROM Departamento;
SELECT * FROM Empleado;
