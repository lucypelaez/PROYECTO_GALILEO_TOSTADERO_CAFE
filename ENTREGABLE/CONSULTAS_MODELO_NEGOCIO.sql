-- Los 5 cafés con mayor facturacion

SELECT c.id_cafe, c.nombre_cafe,
SUM(dv.total_venta) as venta_total
FROM detalle_venta AS dv
INNER JOIN cafe as c
	ON c.id_cafe = dv.id_cafe
GROUP BY nombre_cafe
ORDER BY SUM(dv.total_venta) DESC
LIMIT 5;

-- Las  5 zonas con mayor volumen de facturacion por total_venta

SELECT z.id_zona, z.nombre_zona,
SUM(dv.total_venta)
FROM ZONA as z
INNER JOIN CLIENTE as cl
	ON z.id_zona = cl.id_zona
INNER JOIN VENTA as v
	ON cl.id_cliente = v.id_cliente
INNER JOIN DETALLE_VENTA as dv
	ON v.id_venta = dv.id_venta
GROUP BY nombre_zona
ORDER BY SUM(dv.total_venta) DESC;

-- Las  5 zonas con mayor volumen de facturacion por unidades

SELECT z.id_zona, z.nombre_zona, SUM(dv.cantidad) AS unidades
FROM zona as z
INNER JOIN detalle_venta as dv
ON z.id_zona = cl.id_zona
INNER JOIN cliente as cl
ON cl.id_cliente = v.id_cliente
INNER JOIN venta as v
ON v.id_venta = dv.id_venta
GROUP BY nombre_zona
ORDER BY SUM(dv.cantidad) DESC;

-- Top 3 cafes por valoracion media (minimo 3 valoraciones).

SELECT c.id_cafe, c.nombre_cafe, ROUND(AVG(v.valoracion),2) AS media_valoracion
FROM cafe c
JOIN valoraciones v ON v.id_cafe = c.id_cafe
GROUP BY c.id_cafe, c.nombre_cafe
HAVING COUNT(*) >= 3
ORDER BY media_valoracion DESC
LIMIT 3; 

-- ticket medio.

SELECT 
    ROUND(SUM("total_venta") / COUNT(DISTINCT id_venta), 2) AS ticket_medio_global
FROM DETALLE_VENTA;


-- ticket medio por canal de venta.

SELECT v.canal_venta,
		ROUND(SUM(dv.cantidad * dv.precio_unitario) / COUNT(DISTINCT v.id_venta), 2)
			AS ticket_medio
FROM venta AS v
JOIN detalle_venta AS dv ON v.id_venta = dv.id_venta
GROUP BY v.canal_venta;