## Sentencia SELECT
-- Permite seleccionar columnas de una tabla
-- Todas las columnas en ta tabla con *
SELECT * FROM Episodios;
-- Solo algunas columnas espeficifcando separadas por ,
SELECT episodio_id, titulo FROM Episodios;

## Clausula DISTINC
-- Permite seleccionar valores unicos de una sola columna
SELECT genero FROM Series;
-- Con la clausula Distinc nos entrega un unico valor y no los repite
SELECT DISTINCT genero FROM Series;

## Clausula ORDER BY
-- Permite ordenar de mayor a menor por un campo especifico
SELECT titulo , duracion FROM  Episodios;
-- La calusula va al final para aplicar el orden indicando sobre que campo se ordenanaran
SELECT titulo , duracion FROM  Episodios
ORDER BY titulo DESC; -- ASC por default, orden por numero o por abecedario

## Clausula LIMIT
-- Permite limitar cuantos resultados obtener.
SELECT * FROM Episodios 
LIMIT 5;
-- Limitamos por episodios de mayor duracion, util para tops de datos
SELECT titulo, duracion FROM Episodios
ORDER BY duracion DESC LIMIT 5;

## Clausula WHERE
-- Permite filtrar resultados en funcion de una determinada condicion
SELECT * FROM Series
WHERE genero = 'Drama';

SELECT * FROM Series
WHERE año_lanzamiento > 2010;

## Operadores logicos AND, OR y NOT
## AND: Cuando queremos que se cumplan dos o mas condiciones
## OR: Se utiliza con WHERE para incluir filas donde cualquiera de las condiciones es verdadera
## NOT: Se utiliza con WHERE para incluir solo filas donde una condicion no es verdadera o se satisface
SELECT titulo, duracion, rating_imdb FROM Episodios
WHERE duracion > 45 AND rating_imdb >= 9;

SELECT * FROM Series
WHERE (genero = 'Comedia' OR genero = 'Animación');

SELECT * FROM Series
WHERE genero <> 'Comedia';

## Clausula IN y NOT IN
-- Entrega el mismo resultado que el anterior exluyendo Comedia
SELECT * FROM Series
WHERE genero NOT IN ('Comedia');
-- Entrega Solo comedia
SELECT * FROM Series
WHERE genero IN ('Comedia', 'Fantasia');
-- Entrega todo menos Comedia y Fantasia
SELECT * FROM Series
WHERE genero NOT IN ('Comedia', 'Fantasia');

## Clausula LIKE
-- Se utiliza con WHERE para buscar un patron especifico en una columna con caracteres de % que es e comodin
-- Buscara en todos los titulos los que tengan esta cadena de caracteres tal cual
-- Si se indica %The buscara todas las que terminen en The
-- Si se indica The% buscara todas las que comiencen en The 
-- Si se indica %The% buscara todas las que en algun lado no importa tengan The 
SELECT * FROM Series
WHERE titulo LIKE '%The%';
-- Lo que no contiene con NOT 
SELECT * FROM Series
WHERE titulo NOT LIKE '%The%';

## Clausula GROUP BY 
-- Permite agrupar filas que tienen los mismos valores en filas de resumen, como 
-- "Buscar la cantidad de episodios de cada serie"
-- Siempre debe estar indicado el GROUP BY a que columna se le aplicara la agrupacion
SELECT serie_id, AVG(duracion) AS promedio, SUM(duracion) AS suma_duracion FROM Episodios
WHERE serie_id IN (1,2)
GROUP BY serie_id;

SELECT DISTINCT serie_id FROM Episodios;
SELECT serie_id FROM Episodios GROUP BY 1; -- Agrupa por valores unicos
SELECT serie_id, COUNT(episodio_id) AS count_episodios FROM Episodios GROUP BY serie_id; -- Podemos poner 1 ya que siepre se hace referencia a la columna que en este caso es serie_id
SELECT serie_id, MAX(duracion) FROM Episodios GROUP BY 1;

## Clausula HAVING 
-- Mientrs que WHERE se puede usar con o sin GROUP BY, ya que filtra filas antes de ser arupadas
-- HAVIN debe ser utilizado junto con un GROUP BY
-- Importante WHERE se utiliza antes de GROUP BY y HAVING se utiliza despues de GROUP BY 
-- Y HAVIN siembre va sobre funciones de agregacion
SELECT serie_id, COUNT(episodio_id) AS numero_episodios 
FROM Episodios
GROUP BY serie_id
HAVING COUNT(episodio_id) > 11;

-- Pregunta 1
-- ¿Quien es el actor o actriz que ha participado en la mayor cantidad de series?
SELECT actor_id, COUNT(serie_id) FROM Actuaciones GROUP BY actor_id; -- es el actor Id 18

-- Pregunta 2
-- ¿Cual es la serie con mejor rating promedio segun imdb?
SELECT serie_id, AVG(rating_imdb) AS rating_promedio
FROM Episodios
GROUP BY serie_id
ORDER BY rating_promedio DESC;-- Es la serie 8
SELECT titulo FROM Series WHERE serie_id = 8; -- Arcane

-- Pregunta 3
-- ¿Cual es el episodio con la duración más larga?
SELECT titulo, duracion FROM Episodios
ORDER BY duracion DESC
LIMIT 1; -- 'The Sign of Three', '93'

