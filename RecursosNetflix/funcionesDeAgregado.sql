## Funciones de agregado

## Funcion SUM
-- Permite traer un valor total de campos
-- Definicion de ALIAS con AS para cambiar los nombres a los titulos de los campos
SELECT SUM(duracion) AS suma_duracion FROM Episodios;

SELECT SUM(duracion) AS suma_duracion_del_5 FROM Episodios
WHERE serie_id = 5;

## Funcion COUNT
-- Permite contar la cantidad de elementos que existan
SELECT COUNT(*) FROM Episodios;

-- Por condicion
SELECT COUNT(*) FROM Episodios
WHERE serie_id = 2;

## Funcion MAX
-- Permite obtener el valor Maximo de una determianda columna
SELECT MAX(duracion) FROM Episodios
WHERE serie_id = 2;

## Funcion MIN
-- Permite obtener el valor Minimo de una determianda columna
SELECT MIN(duracion) FROM Episodios
WHERE serie_id = 2;

## Funcion AVG
-- Permite obtener el promedio de valores
SELECT AVG(duracion) FROM Episodios
WHERE serie_id = 2; 
-- Para promediar todos los 1 y los 2 que existan
SELECT AVG(duracion) FROM Episodios
WHERE serie_id IN (1, 2); 

