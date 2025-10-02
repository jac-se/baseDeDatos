CREATE TABLE departamentos(
  id SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);

CREATE TABLE empleados (
id SERIAL PRIMARY KEY,
nombre VARCHAR (100) NOT NULL,
puesto VARCHAR(100) NOT NULL,
salario NUMERIC(10,2) NOT NULL,
departamento_id INT REFERENCES departamentos(id)
);