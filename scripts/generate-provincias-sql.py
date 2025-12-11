import pandas as pd

# Read the CSV file
df = pd.read_csv('localidades.csv')

# Filtrar solo las filas donde 'categoria' sea diferente de 'Entidad'
df = df[df['categoria'] != 'Entidad']

# Group by provincia_id and get the first row for each provincia
provincia_df = df.groupby('provincia_id').first().reset_index()

# Generate INSERT SQL statements
print("-- INSERT statements for Provincias table\n")

for _, row in provincia_df.iterrows():
    provincia_id = str(row['provincia_id']).replace("'", "''")
    nombre = str(row['provincia_nombre']).replace("'", "''")
    
    # Handle centroide values (NULL if NaN)
    centroide_lat = row['centroide_lat'] if pd.notna(row['centroide_lat']) else None
    centroide_lon = row['centroide_lon'] if pd.notna(row['centroide_lon']) else None
    
    # Build the INSERT statement
    sql = "INSERT INTO Provincias (id, nombre, nombreCompleto, centroideLat, centroideLon, habilitado) VALUES ("
    sql += f"'{provincia_id}', "
    sql += f"'{nombre}', "
    sql += "NULL, "  # nombreCompleto siempre NULL
    sql += f"{centroide_lat if centroide_lat is not None else 'NULL'}, "
    sql += f"{centroide_lon if centroide_lon is not None else 'NULL'}, "
    sql += "'S'"
    sql += ");"
    
    print(sql)