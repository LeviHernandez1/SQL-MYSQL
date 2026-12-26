-- ¿Qué géneros son más prevalentes en la base de datos NetflixDB? 
-- Genera una lista de los distintos géneros y la cantidad de series por cada uno.
USE NetflixDB;

SELECT genero, COUNT(*) AS 'Cantidad_series' FROM Series
GROUP BY genero
ORDER BY Cantidad_series DESC;

-- Esta consulta SQL nos permite ver cuántas series hay en cada género dentro de la base de datos NetflixDB. 
-- Agrupando las series por su género y contándolas, podemos identificar cuáles géneros son más prevalentes.

-- ¿Cuáles son las tres series con mayor rating IMDB y cuántos episodios tienen? 
-- Considera usar un JOIN para combinar la información de las tablas de series y episodios.

SELECT 
	s.titulo, 
	ROUND(AVG(e.rating_imdb),2) AS 'rating_promedio', -- Para redondear a la cantidad de digitos en sql utilizamos ROUND y se especifica cuantos digitos al final
    COUNT(e.episodio_id) AS 'Episodios' 
FROM Series AS s
INNER JOIN Episodios AS e
	ON s.serie_id = e.serie_id
GROUP BY s.serie_id, s.titulo
ORDER BY rating_promedio DESC
LIMIT 3;

-- Con esta consulta, identificamos las tres series con el mayor rating IMDB 
-- en la base de datos y contamos cuántos episodios tiene cada una de ellas, combinando información de las tablas Series y Episodios.

-- ¿Cuál es la duración total de todos los episodios para la serie "Stranger Things"? 
-- Este análisis te permitirá entender el compromiso temporal necesario para ver una serie completa.
SELECT s.titulo, SUM(e.duracion) AS 'Duracion total de la serie' FROM Episodios AS e
INNER JOIN Series AS s
ON e.serie_id = s.serie_id
WHERE s.titulo = 'Stranger things';

