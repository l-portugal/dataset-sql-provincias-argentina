CREATE TABLE IF NOT EXISTS Provincias
(
    id             varchar(20)                          not null primary key,
    nombre         varchar(100)                         not null,
    nombreCompleto varchar(150)                         null,
    centroideLat   decimal(8, 6)                        null,
    centroideLon   decimal(9, 6)                        null,
    fechaCreado    datetime default current_timestamp() null,
    habilitado     char     default 'S'                 null
)

-- INSERT statements for Provincias table

INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('2', 'Ciudad Autónoma de Buenos Aires', NULL, -34.6132917290185, -58.3887517365082, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('6', 'Buenos Aires', NULL, -35.0330734347841, -60.2806197287099, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('10', 'Catamarca', NULL, -27.9072844349135, -65.8265242094263, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('14', 'Córdoba', NULL, -32.1759165218621, -64.5765483175138, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('18', 'Corrientes', NULL, -28.507677249655, -59.04433283502, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('22', 'Chaco', NULL, -26.602273964006, -60.9492636999567, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('26', 'Chubut', NULL, -42.0119886969656, -65.3064500926092, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('30', 'Entre Ríos', NULL, -31.8673630759862, -58.445702857466, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('34', 'Formosa', NULL, -24.1490607210153, -60.692324164757, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('38', 'Jujuy', NULL, -23.3419368713503, -66.0901014487309, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('42', 'La Pampa', NULL, -37.1521838816608, -64.0140550927574, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('46', 'La Rioja', NULL, -28.5834031870202, -66.8036412937626, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('50', 'Mendoza', NULL, -35.0009124317209, -67.5161818289008, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('54', 'Misiones', NULL, -27.909806877888, -55.7532126178864, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('58', 'Neuquén', NULL, -39.2395006622098, -70.9180131491474, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('62', 'Río Negro', NULL, -41.0954235915941, -63.9092240856567, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('66', 'Salta', NULL, -24.4402117565864, -64.0003361370349, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('70', 'San Juan', NULL, -31.4480943761332, -68.5425141343624, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('74', 'San Luis', NULL, -32.0607491134468, -65.8276913716033, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('78', 'Santa Cruz', NULL, -49.9859909808201, -68.9130816915927, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('82', 'Santa Fe', NULL, -32.7846557002825, -61.605481877095, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('86', 'Santiago del Estero', NULL, -29.5347584629763, -62.2668040651927, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('90', 'Tucumán', NULL, -26.6843396000243, -65.0481349066456, 'S');
INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ('94', 'Tierra del Fuego, Antártida e Islas del Atlántico Sur', NULL, -53.7870473449159, -67.7132350718047, 'S');
