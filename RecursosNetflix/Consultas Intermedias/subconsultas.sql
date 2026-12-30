## SUBCONSULTAS
-- Es una consulta dentro de otra consulta sql.
-- Permite hacer operaciones mas complejas.
-- Combina informacion de una o mas tablas en una sola consulta.
USE NetflixDB;

SELECT serie_id FROM Series WHERE titulo = 'The office' ; -- Es el id 13
SELECT * FROM Episodios WHERE serie_id = 13;

-- Mejorando la consulta con un Join pero tambien se puede por subconsulta
-- Esto automatiza de mejor manera la busqueda y evita hacer consultas por separado
-- La subconsulta va dentro de paréntesis y se utiliza dentro de la cláusula WHERE de la consulta principal
SELECT * FROM Episodios
WHERE serie_id = (SELECT serie_id FROM Series WHERE titulo = 'The Office');

-- Consulta de clase
SELECT * FROM Episodios
WHERE serie_id = (SELECT AVG(rating_imdb) AS promedio_ratingIMDB FROM Episodios
GROUP BY serie_id);
