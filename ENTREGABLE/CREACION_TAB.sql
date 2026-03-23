CREATE TABLE "CLIENTE" (
	"id_cliente"	INTEGER NOT NULL,
	"nombre_cliente"	TEXT NOT NULL,
	"email_cliente"	TEXT NOT NULL,
	"id_zona"	INTEGER NOT NULL,
	PRIMARY KEY("id_cliente"),
	FOREIGN KEY("id_zona") REFERENCES "ZONA"("id_zona")
)


CREATE TABLE "ZONA" (
	"id_zona"	INTEGER NOT NULL,
	"nombre_zona"	TEXT NOT NULL,
	PRIMARY KEY("id_zona")
)

CREATE TABLE "CAFE" (
	"id_cafe"	INTEGER NOT NULL,
	"nombre_cafe"	TEXT NOT NULL,
	"origen_cafe"	TEXT NOT NULL,
	"proceso_cafe"	TEXT NOT NULL,
	"nivel_tueste"	TEXT NOT NULL,
	PRIMARY KEY("id_cafe")
)

CREATE TABLE "VENTA" (
	"id_venta"	INTEGER NOT NULL,
	"fecha_venta"	TEXT NOT NULL,
	"canal_venta"	TEXT NOT NULL,
	"id_cliente"	INTEGER NOT NULL,
	PRIMARY KEY("id_venta"),
	FOREIGN KEY("id_cliente") REFERENCES "CAFE"("id_cafe")
)


CREATE TABLE "DETALLE_VENTA" (
	"id_venta"	INTEGER NOT NULL,
	"id_cafe"	INTEGER NOT NULL,
	"formato_paquete"	TEXT NOT NULL,
	"precio_unitario"	REAL NOT NULL,
	"cantidad"	INTEGER NOT NULL,
	"total_venta"	REAL NOT NULL,
	PRIMARY KEY("id_venta","id_cafe","formato_paquete"),
	FOREIGN KEY("id_cafe") REFERENCES "CAFE"("id_cafe"),
	FOREIGN KEY("id_venta") REFERENCES "VENTA"("id_venta")
)

CREATE TABLE "VALORACION" (
	"id_venta"	INTEGER NOT NULL,
	"id_cafe"	INTEGER NOT NULL,
	"id_cliente"	INTEGER NOT NULL,
	"valoracion"	INTEGER,
	"comentario_valoracion"	TEXT,
	PRIMARY KEY("id_venta","id_cafe"),
	FOREIGN KEY("id_cafe") REFERENCES "CAFE"("id_cafe"),
	FOREIGN KEY("id_cliente") REFERENCES "CLIENTE"("id_cliente"),
	FOREIGN KEY("id_venta") REFERENCES "VENTA"("id_venta")
)


