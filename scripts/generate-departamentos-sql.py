import pandas as pd

# Read the CSV file
df = pd.read_csv('localidades.csv')

# Filtrar solo las filas donde 'categoria' sea diferente de 'Entidad'
# df = df[df['categoria'] != 'Entidad']

# Group by departamento_id and get the first row for each departamento
departamento_df = df.groupby('departamento_id').first().reset_index()

# Generate INSERT SQL statements
print("-- INSERT statements for Departamentos table\n")

for _, row in departamento_df.iterrows():
    departamento_id = str(row['departamento_id']).replace("'", "''").replace(".0", "")
    nombre = str(row['departamento_nombre']).replace("'", "''")
    provincia_id = str(row['provincia_id']).replace("'", "''")
    
    # Handle centroide values (NULL if NaN)
    centroide_lat = row['centroide_lat'] if pd.notna(row['centroide_lat']) else None
    centroide_lon = row['centroide_lon'] if pd.notna(row['centroide_lon']) else None
    
    # Build the INSERT statement
    sql = "INSERT INTO Departamentos (id, nombre, centroideLat, centroideLon, provinciaId, habilitado) VALUES ("
    sql += f"'{departamento_id}', "
    sql += f"'{nombre}', "
    sql += f"{centroide_lat if centroide_lat is not None else 'NULL'}, "
    sql += f"{centroide_lon if centroide_lon is not None else 'NULL'}, "
    sql += f"'{provincia_id}', "
    sql += "'S'"
    sql += ");"
    
    print(sql)

