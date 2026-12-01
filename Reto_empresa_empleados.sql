-- Crear y usar la base de datos
CREATE DATABASE empresa_empleados;
USE empresa_empleados;

-- Tabla Departamentos
CREATE TABLE Departamentos (
    ID_Departamento INT PRIMARY KEY,
    Nombre_Departamento VARCHAR(50) NOT NULL
);

-- Tabla Empleados
CREATE TABLE Empleados (
    ID_Empleado INT PRIMARY KEY,
    Nombre_Empleado VARCHAR(100) NOT NULL,
    Cargo VARCHAR(50) NOT NULL,
    Salario DECIMAL(10,2) NOT NULL,
    ID_Departamento INT,
    FOREIGN KEY (ID_Departamento) REFERENCES Departamentos(ID_Departamento)
);

-- Datos de prueba: Departamentos
INSERT INTO Departamentos (ID_Departamento, Nombre_Departamento) VALUES
(1, 'Ventas'),
(2, 'Sistemas'),
(3, 'Recursos Humanos');

-- Datos de prueba: Empleados
INSERT INTO Empleados (ID_Empleado, Nombre_Empleado, Cargo, Salario, ID_Departamento) VALUES
(1, 'Ana Torres', 'Vendedora', 2500000.00, 1),
(2, 'Carlos Pérez', 'Desarrollador', 4500000.00, 2),
(3, 'Laura Gómez', 'Analista de Datos', 4000000.00, 2),
(4, 'Juan Rojas', 'Reclutador', 3000000.00, 3),
(5, 'María Díaz', 'Gerente de Ventas', 5000000.00, 1);

-- Consulta 1: ver todos los empleados
SELECT * FROM Empleados;

-- Consulta 2: empleado con su departamento
SELECT Empleados.Nombre_Empleado, Empleados.Cargo, Empleados.Salario, Departamentos.Nombre_Departamento
FROM Empleados
INNER JOIN Departamentos ON Empleados.ID_Departamento = Departamentos.ID_Departamento;
