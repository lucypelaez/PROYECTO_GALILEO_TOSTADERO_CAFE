INSERT INTO CAFE (id_cafe, nombre_cafe, origen_cafe, proceso_cafe, nivel_tueste)
SELECT DISTINCT id_cafe, nombre_cafe, origen_cafe, proceso_cafe, nivel_tueste
FROM ventas_cafe_raw;

INSERT INTO ZONA (id_zona, nombre_zona)
SELECT DISTINCT id_zona, nombre_zona
FROM ventas_cafe_raw;

INSERT INTO CLIENTE (id_cliente, nombre_cliente, email_cliente, id_zona)
SELECT DISTINCT id_cliente, nombre_cliente, email_cliente, id_zona
FROM ventas_cafe_raw;

INSERT INTO VENTA (id_venta, fecha_venta, canal_venta, id_cliente)
SELECT DISTINCT id_venta, fecha_venta, canal_venta, id_cliente
FROM ventas_cafe_raw;

INSERT INTO DETALLE_VENTA (id_venta, id_cafe, formato_paquete, precio_unitario, cantidad, total_venta)
SELECT DISTINCT id_venta, id_cafe, formato_paquete, precio_unitario, cantidad, total_venta
FROM ventas_cafe_raw;

INSERT INTO valoracion (id_venta, id_cafe, id_cliente, valoracion, comentario_valoracion)
SELECT DISTINCT id_venta, id_cafe, id_cliente, valoracion, comentario_valoracion
FROM ventas_cafe_raw;


