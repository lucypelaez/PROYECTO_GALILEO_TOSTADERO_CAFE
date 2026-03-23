-- Cuenta el número de filas totales de la tabla de datos original

SELECT COUNT(*) AS filas_raw FROM "ventas_cafe_raw";

-- Elimina los duplicados de la columna id_ventas

SELECT COUNT(DISTINCT id_venta) AS ventas_unicas_raw FROM ventas_cafe_raw;

-- Calcula la suma del total de la columna total_venta

SELECT ROUND(SUM(total_venta), 2) AS facturacion_raw FROM ventas_cafe_raw;