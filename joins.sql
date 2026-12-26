## Tipos de JOINS
-- INNER JOIN
-- LEFT JOIN
-- RIGHT JOIN
-- FULL JOIN
-- CROSS JOIN

## INNER JOIN
-- Permite combinar filas de dos o mas tablas, basandonos en una condicion en comun
-- Solo trae los registros que coincidan en ambas tablas
-- Unir tabla series con actuaciones
SELECT * FROM Series;
SELECT * FROM Actuaciones;

SELECT * FROM Series
INNER JOIN Actuaciones
ON Series.serie_id = Actuaciones.serie_id;

SELECT 
s.titulo,
a.personaje
FROM Series AS s
INNER JOIN Actuaciones AS a
ON s.serie_id = a.serie_id
WHERE titulo = 'The Crown';

## Evaluacion diagnostica
SELECT * FROM Series
INNER JOIN Episodios
ON Series.serie_id = Episodios.serie_id
LIMIT 10;

-- titulo_serie, titulo_episodio, duracion 
SELECT
s.titulo AS titulo_serie,
e.titulo AS titulo_episodio,
e.duracion
FROM Series AS s
INNER JOIN Episodios AS e
ON s.serie_id = e.serie_id
WHERE s.titulo = 'Stranger Things';

## LEFT JOIN / LEFT OUTER JOIN
-- Combina los registros comunes en dos tablas pero ademas todos los de la primer tabla 
SELECT 
Series.titulo AS 'Titulo de la serie',
Episodios.titulo AS 'Titulo de episodio'
FROM Series
LEFT JOIN Episodios
ON Series.serie_id = Episodios.serie_id
ORDER BY Series.titulo;

-- Ejercicio de clase
SELECT 
s.titulo AS 'Titulo de la Serie',
e.titulo AS 'Titulo del Episodio',
rating_imdb AS 'Rating IMDB'
FROM Series AS s
LEFT JOIN Episodios AS e
ON s.serie_id = e.serie_id
ORDER BY s.titulo ASC;

-- Ejercicio de clase
SELECT
s.titulo AS 'Título de la Serie',
e.titulo AS 'Título del Episodio',
rating_imdb AS 'Rating IMDB'
FROM Series AS s
LEFT JOIN Episodios AS e
ON s.serie_id = e.serie_id
WHERE s.titulo = 'Stranger Things'
ORDER BY rating_imdb DESC;

## RIGHT JOIN - No es muy utilizado es mas utilizado el LEFT o INNER
-- Funciona similar a Left Join pero en ves de incluir todo lo de la primer tabla y lo de enmedio que concida entre las dos tablas ara lo contrario
-- Tomara lo que coincide entre la primera y segunda tabla y tomara todo lo de la segunda tabla
SELECT
Series.titulo AS 'Titulo de la serie',
Episodios.titulo AS 'Titulo del episodio'
FROM Episodios
RIGHT JOIN Series
ON Episodios.serie_id = Series.serie_id
ORDER BY Series.titulo;

-- Ejercicio de clase
SELECT
s.titulo AS 'Título de la Serie',
e.titulo AS 'Título del Episodio',
duracion AS 'Duración'
FROM Episodios AS e
RIGHT JOIN Series AS s
ON e.serie_id = s.serie_id
WHERE duracion > 30
ORDER BY s.titulo ASC;

