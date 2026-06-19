create database dw_quality_bcrp
use dw_quality_bcrp


CREATE TABLE staging_expectativas (
    id INT,
    fecha_de_encuesta DATE,
    categoria VARCHAR(50),
    subcategoria VARCHAR(100),
    expectativa VARCHAR(20)
);
BULK INSERT staging_expectativas
FROM 'C:\Users\Lenovo\Desktop\data-expectativas-inflacion-bronce.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
);

select*from staging_expectativas
------------------------------------------



CREATE TABLE expectativas_inflacion (
    id INT,
    fecha_de_encuesta DATE,
    categoria VARCHAR(50),
    subcategoria VARCHAR(100),
    expectativa DECIMAL(5,2)
);

INSERT INTO expectativas_inflacion
SELECT
    id,
    fecha_de_encuesta,
    categoria,
    subcategoria,
    TRY_CAST(NULLIF(expectativa, 'null') AS DECIMAL(5,2))
FROM staging_expectativas;

select*from expectativas_inflacion

/*Reglas de Calidad*/
/*******************************************************/

/*1. Completitud*/
SELECT *
FROM expectativas_inflacion
WHERE id IS NULL
   OR fecha_de_encuesta IS NULL
   OR categoria IS NULL
   OR subcategoria IS NULL
   OR expectativa IS NULL;
/*2. Unicidad*/
SELECT id, COUNT(*) AS duplicados
FROM expectativas_inflacion
GROUP BY id
HAVING COUNT(*) > 1;
/*3. Validez*/
SELECT *
FROM expectativas_inflacion
WHERE expectativa < -10.00
   OR expectativa > 100.00;
/*4. Consistencia*/
SELECT *
FROM expectativas_inflacion
WHERE categoria = 'economico'
  AND expectativa IS NULL;
/*5. Integridad*/
SELECT *
FROM expectativas_inflacion
WHERE fecha_de_encuesta > GETDATE()
   OR fecha_de_encuesta < '1990-01-01';
/*6. Score de calidad*/
SELECT
    ( 100.0 * SUM(CASE WHEN expectativa IS NOT NULL THEN 1 ELSE 0 END) / COUNT(*)
    ) * 0.30 +
	(100.0 * SUM(CASE WHEN expectativa BETWEEN -10 AND 100 THEN 1 ELSE 0 END) / COUNT(*)
    ) * 0.30 +
	(100.0 * COUNT(DISTINCT id) / COUNT(*)
    ) * 0.40
AS dq_score
FROM expectativas_inflacion;