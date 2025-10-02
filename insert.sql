-- Insertar departamentos
INSERT INTO departamentos (nombre) VALUES
('Recursos Humanos'),
('Tecnología'),
('Ventas'),
('Finanzas');

-- Insertar empleados
INSERT INTO empleados (nombre, puesto, salario, departamento_id) VALUES
('Ana López', 'Desarrolladora', 35000, 2),
('Carlos Pérez', 'Analista de Datos', 40000, 2),
('María García', 'Vendedora', 25000, 3),
('Juan Hernández', 'Gerente de Ventas', 50000, 3),
('Sofía Torres', 'Contadora', 30000, 4),
('Luis Martínez', 'Reclutador', 28000, 1);