-- Consulta libre: recomendacion de cafe para "snobs" (ventas + valoracion).

SELECT c.nombre_cafe, dv.formato_paquete,
	COUNT(dv.cantidad) AS "cantidad",
	ROUND(AVG(v.valoracion),2) AS "valoracion media"
FROM detalle_venta dv INNER JOIN cafe c
	ON dv.id_cafe = c.id_cafe
INNER JOIN valoraciones v
	ON c.id_cafe =  v.id_cafe
GROUP BY c.nombre_cafe, dv.formato_paquete
ORDER BY "cantidad" DESC,"valoracion media" DESC;

-- Cuales son los cafés con una valoracion_media mejor ordenados de forma descendente

SELECT
	c.nombre_cafe,
	ROUND(AVG(v.valoracion), 2) AS valoracion_media,
	COUNT(v.valoracion) AS num_opiniones
FROM CAFE c 
INNER JOIN valoraciones v ON c.id_cafe = v.id_cafe
GROUP BY c.nombre_cafe
ORDER BY valoracion_media DESC;


SELECT 
    c.nombre_cafe, 
    ROUND(AVG(v.valoracion), 2) AS valoracion_media,
    COUNT(v.valoracion) AS num_opiniones
FROM CAFE c 
INNER JOIN valoraciones v ON c.id_cafe = v.id_cafe
GROUP BY c.id_cafe, c.nombre_cafe
ORDER BY valoracion_media DESC;

-- ¿qué canal tiene más operaciones de venta? 50 % ventas online / 50 % ventas tienda (PMV online 33.69/ tienda 35.12) 

SELECT 
canal_venta,
count(canal_venta) as operaciones_por_canal
FROM VENTA
group by canal_venta
order by operaciones_por_canal DESC;


SELECT 
    v.canal_venta, 
    COUNT(DISTINCT v."id_venta") AS total_tickets,
    ROUND(SUM(dv."total_venta"), 2) AS facturacion_total,
    ROUND((COUNT(DISTINCT v."id_venta") * 100.0 / (SELECT COUNT(*) FROM VENTA)), 2) AS porcentaje_presencia
FROM VENTA AS v
INNER JOIN DETALLE_VENTA AS dv ON v."id_venta" = dv.id_venta
GROUP BY v.canal_venta
ORDER BY total_tickets DESC;

-- ¿Cuál es el ticket medio por zona?

SELECT 
    z."nombre_zona", 
    ROUND(AVG(dv."total_venta"), 2) AS ticket_medio_zona
FROM ZONA AS z
INNER JOIN CLIENTE AS cl ON z."id_zona" = cl."id_zona"
INNER JOIN VENTA AS v ON cl."id_cliente" = v."id_cliente"
INNER JOIN DETALLE_VENTA AS dv ON v."id_venta" = dv."id_venta"
GROUP BY z."nombre_zona"
ORDER BY ticket_medio_zona DESC;

-- ¿cuál es el ticket medio por zona y facturacion por zona?

SELECT 
    z."nombre_zona", 
    COUNT(DISTINCT v."id_venta") AS total_tickets,
    ROUND(AVG(dv."total_venta"), 2) AS ticket_medio_zona,
    ROUND(SUM(dv."total_venta"), 2) AS facturacion_total
FROM ZONA AS z
INNER JOIN CLIENTE AS cl ON z."id_zona" = cl."id_zona"
INNER JOIN VENTA AS v ON cl."id_cliente" = v."id_cliente"
INNER JOIN DETALLE_VENTA AS dv ON v."id_venta" = dv."id_venta"
GROUP BY z."nombre_zona"
ORDER BY facturacion_total DESC;

-- -- valoraciones vs proceso_cafe, nivel_tueste: las mejores valoraciones son para cafes con un proceso de lavado y nivel de tueste medio

SELECT 
    c.proceso_cafe, c.nivel_tueste,
    ROUND(AVG(v.valoracion), 2) AS valoracion_media,
    COUNT(v.valoracion) AS total_opiniones
FROM CAFE AS c
INNER JOIN valoraciones AS v ON c.id_cafe = v.id_cafe
GROUP BY c.proceso_cafe, c.nivel_tueste
ORDER BY total_opiniones DESC;

-- Nivel de tueste con mejores valoraciones

SELECT 
    c."nivel_tueste", 
    ROUND(AVG(v.valoracion), 2) AS valoracion_media,
    COUNT(v.valoracion) AS total_opiniones,
    MIN(v.valoracion) AS nota_minima,
    MAX(v.valoracion) AS nota_maxima
FROM CAFE AS c
INNER JOIN valoraciones AS v ON c.id_cafe = v.id_cafe
GROUP BY c."nivel_tueste"
ORDER BY valoracion_media DESC;

-- proceso_cafe con mejores valoraciones

SELECT 
    c."proceso_cafe", 
    ROUND(AVG(v.valoracion), 2) AS valoracion_media,
    COUNT(v.valoracion) AS total_opiniones
FROM CAFE AS c
INNER JOIN valoraciones AS v ON c.id_cafe = v.id_cafe
GROUP BY c."proceso_cafe"
ORDER BY valoracion_media DESC;

-- cafe con mejores valoraciones

SELECT 
    c."nombre_cafe", 
    ROUND(AVG(v.valoracion), 2) AS valoracion_media,
    COUNT(v.valoracion) AS total_opiniones
FROM CAFE AS c
INNER JOIN valoraciones AS v ON c.id_cafe = v.id_cafe
GROUP BY c."nombre_cafe"
ORDER BY valoracion_media DESC;


-- que formato se vende más?

SELECT 
    formato_paquete, 
    COUNT(*) AS veces_comprado,
    SUM(cantidad) AS unidades_totales,
    ROUND(SUM("total_venta"), 2) AS facturacion_por_formato
FROM DETALLE_VENTA
GROUP BY formato_paquete
ORDER BY unidades_totales DESC;

-- Top 5 clientes con más ventas_cafe_raw

SELECT cl.id_cliente,
       cl.nombre_cliente,
       SUM(dv.cantidad * dv.precio_unitario) AS total_gastado
FROM cliente AS cl
JOIN venta AS v ON cl.id_cliente = v.id_cliente
JOIN detalle_venta AS dv ON v.id_venta = dv.id_venta
GROUP BY cl.id_cliente, cl.nombre_cliente
ORDER BY total_gastado DESC
LIMIT 5;

