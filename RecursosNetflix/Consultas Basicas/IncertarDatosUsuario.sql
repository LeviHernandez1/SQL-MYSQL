-- Incertar datos en tabla
USE blogdb;

-- El ID fue autoincremental por eso no lo ponemos
INSERT INTO usuarios (Nombre, Email, FechaRegistro) VALUES (
	'Juan', 'juan.ejemplo@mail.com', '2024-06-01'
    );
SELECT * FROM usuarios; 

