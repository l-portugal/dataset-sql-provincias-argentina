import pandas as pd

# Read the CSV file
df = pd.read_csv('localidades.csv')

# Filtrar solo las filas donde 'categoria' sea diferente de 'Entidad'
# df = df[df['categoria'] != 'Entidad']

# Generate INSERT SQL statements
print("-- INSERT statements for Localidades table\n")

for _, row in df.iterrows():
    localidad_id = str(row['id']).replace("'", "''").replace(".0", "")
    nombre = str(row['nombre']).replace("'", "''")
    departamento_id = str(row['departamento_id']).replace("'", "''").replace(".0", "")
    
    # Handle centroide values (NULL if NaN)
    centroide_lat = row['centroide_lat'] if pd.notna(row['centroide_lat']) else None
    centroide_lon = row['centroide_lon'] if pd.notna(row['centroide_lon']) else None
    
    # Build the INSERT statement
    sql = "INSERT INTO Localidades (id, nombre, centroideLat, centroideLon, departamentoId, habilitado) VALUES ("
    sql += f"'{localidad_id}', "
    sql += f"'{nombre}', "
    sql += f"{centroide_lat if centroide_lat is not None else 'NULL'}, "
    sql += f"{centroide_lon if centroide_lon is not None else 'NULL'}, "
    sql += f"'{departamento_id}', "
    sql += "'S'"
    sql += ");"
    
    print(sql)

