# Base de Datos SQL - Provincias, Departamentos y Localidades de Argentina

Repositorio con archivos SQL listos para importar que contienen información geográfica completa de Argentina: provincias, departamentos y localidades con sus coordenadas geográficas y relaciones jerárquicas.

## 📋 Descripción

Este repositorio proporciona tres archivos SQL con datos estructurados de la división administrativa de Argentina:

- **provincias.sql**: Tabla con todas las provincias argentinas (24 provincias + CABA)
- **departamentos.sql**: Tabla con todos los departamentos/comunas de Argentina
- **localidades.sql**: Tabla con todas las localidades de Argentina

Cada archivo incluye:
- Definición de la tabla (CREATE TABLE)
- Sentencias INSERT con todos los registros
- Coordenadas geográficas (centroide latitud/longitud)
- Relaciones jerárquicas entre las entidades
- Campos de auditoría (fecha de creación, habilitado)

## 🚀 Uso Rápido

### Importar a MySQL/MariaDB

```bash
mysql -u usuario -p nombre_base_datos < provincias.sql
mysql -u usuario -p nombre_base_datos < departamentos.sql
mysql -u usuario -p nombre_base_datos < localidades.sql
```

### Importar a PostgreSQL

```bash
psql -U usuario -d nombre_base_datos -f provincias.sql
psql -U usuario -d nombre_base_datos -f departamentos.sql
psql -U usuario -d nombre_base_datos -f localidades.sql
```

### Estructura de las Tablas

#### Tabla: Provincias
- `id` (varchar): Identificador único de la provincia
- `nombre` (varchar): Nombre de la provincia
- `nombreCompleto` (varchar): Nombre completo (puede ser NULL)
- `centroideLat` (decimal): Latitud del centroide
- `centroideLon` (decimal): Longitud del centroide
- `fechaCreado` (datetime): Fecha de creación del registro
- `habilitado` (char): Indica si el registro está habilitado ('S'/'N')

#### Tabla: Departamentos
- `id` (varchar): Identificador único del departamento
- `nombre` (varchar): Nombre del departamento
- `centroideLat` (decimal): Latitud del centroide
- `centroideLon` (decimal): Longitud del centroide
- `provinciaId` (varchar): Referencia a la provincia (FK)
- `fechaCreado` (datetime): Fecha de creación del registro
- `habilitado` (char): Indica si el registro está habilitado ('S'/'N')

#### Tabla: Localidades
- `id` (varchar): Identificador único de la localidad
- `nombre` (varchar): Nombre de la localidad
- `centroideLat` (decimal): Latitud del centroide
- `centroideLon` (decimal): Longitud del centroide
- `departamentoId` (varchar): Referencia al departamento (FK)
- `fechaCreado` (datetime): Fecha de creación del registro
- `habilitado` (char): Indica si el registro está habilitado ('S'/'N')

### Ejemplo de Consultas

```sql
-- Obtener todas las localidades de una provincia
SELECT l.nombre, l.centroideLat, l.centroideLon
FROM Localidades l
JOIN Departamentos d ON l.departamentoId = d.id
JOIN Provincias p ON d.provinciaId = p.id
WHERE p.nombre = 'Buenos Aires';

-- Contar localidades por provincia
SELECT p.nombre, COUNT(l.id) as total_localidades
FROM Provincias p
LEFT JOIN Departamentos d ON p.id = d.provinciaId
LEFT JOIN Localidades l ON d.id = l.departamentoId
GROUP BY p.id, p.nombre
ORDER BY total_localidades DESC;
```

## 📁 Estructura del Repositorio

```
dataset-sql-provincias-argentina/
├── provincias.sql          # Archivo SQL con provincias
├── departamentos.sql       # Archivo SQL con departamentos
├── localidades.sql         # Archivo SQL con localidades
├── dataset/
│   └── localidades.csv     # Dataset fuente (ver sección de generación)
└── scripts/
    ├── generate-provincias-sql.py
    ├── generate-departamentos-sql.py
    ├── generate-localidades-sql.py
    └── requirements.txt
```

---

## 🔧 Generación y Modificación de los Datos

Si necesitas modificar, filtrar o regenerar los archivos SQL, esta sección explica cómo se generan los datos.

### Origen de los Datos

Los archivos SQL se generan a partir de un dataset CSV (`dataset/localidades.csv`) que contiene información geográfica de Argentina. Los scripts en Python procesan este CSV y generan las sentencias SQL correspondientes.

### Requisitos para Generar

- Python 3.10 o superior
- pip (gestor de paquetes de Python)

### Instalación

1. Clona este repositorio:
```bash
git clone https://github.com/l-portugal/dataset-sql-provincias-argentina.git
cd dataset-sql-provincias-argentina
```

2. Crea un entorno virtual (recomendado):
```bash
python3 -m venv venv
source venv/bin/activate  # En Windows: venv\Scripts\activate
```

3. Instala las dependencias:
```bash
cd scripts
pip install -r requirements.txt
```

### Generar los Archivos SQL

Los scripts deben ejecutarse desde el directorio `scripts/` y requieren que el archivo `localidades.csv` esté en el directorio `dataset/`.

#### Generar provincias.sql

```bash
cd scripts
python3 generate-provincias-sql.py > ../provincias.sql
```

#### Generar departamentos.sql

```bash
cd scripts
python3 generate-departamentos-sql.py > ../departamentos.sql
```

#### Generar localidades.sql

```bash
cd scripts
python3 generate-localidades-sql.py > ../localidades.sql
```

### Modificar o Filtrar los Datos

Si necesitas modificar los datos antes de generar los SQL:

1. **Modificar el dataset CSV**: Edita `dataset/localidades.csv` según tus necesidades
2. **Modificar los scripts**: Los scripts Python permiten agregar filtros o transformaciones:
   - `generate-provincias-sql.py`: Filtra por categoría (excluye 'Entidad')
   - `generate-departamentos-sql.py`: Genera todos los departamentos
   - `generate-localidades-sql.py`: Genera todas las localidades

3. **Ejemplo de filtrado**: Para excluir una provincia específica, modifica el script correspondiente:
```python
# En generate-localidades-sql.py
df = df[df['provincia_id'] != 46]  # Excluye provincia 46
```

### Dependencias

- `numpy==2.2.6`
- `pandas==2.3.3`
- `python-dateutil==2.9.0.post0`
- `pytz==2025.2`
- `six==1.17.0`
- `tzdata==2025.2`

### Notas Técnicas

- Los scripts manejan valores NULL en los campos de coordenadas geográficas
- Los nombres se escapan correctamente para evitar problemas con comillas simples en SQL
- El script de provincias filtra registros con categoría 'Entidad'
- El script de localidades excluye la provincia con ID 46

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor, abre un issue o un pull request si deseas mejorar este proyecto.

## 📄 Licencia

Este proyecto está disponible para uso libre.
