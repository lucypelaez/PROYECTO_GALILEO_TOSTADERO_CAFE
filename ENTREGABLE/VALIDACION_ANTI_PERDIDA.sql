
SELECT COUNT(*) AS filas_normalizadas_desde_detalle
FROM DETALLE_VENTA;


SELECT COUNT(*) AS eventos_unicos_normalizado
FROM VENTA;

SELECT ROUND(SUM(total_venta)) AS facturacion_normalizada
FROM DETALLE_VENTA;
```


