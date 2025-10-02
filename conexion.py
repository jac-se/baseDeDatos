import psycopg2

def conectar():
    try:
        # Conexión a PostgreSQL
        conexion = psycopg2.connect(
            host="localhost",      # o la IP de tu contenedor
            port="5432",           # puerto por defecto de PostgreSQL
            database="credenciales", # tu base de datos
            user="Admin",       # usuario (por defecto postgres)
            password="p4ssw0rdDB"       # contraseña que definiste en Docker
        )

        print("Conexión exitosa a la base de datos")

        # Crear un cursor para ejecutar consultas
        cursor = conexion.cursor()

        # Ejemplo: listar tablas
        cursor.execute("SELECT table_name FROM information_schema.tables WHERE table_schema='public';")
        tablas = cursor.fetchall()

        print("Tablas en la base de datos:")
        for t in tablas:
            print("-", t[0])

        # Cerrar cursor y conexión
        cursor.close()
        conexion.close()
        print("Conexión cerrada")

    except Exception as e:
        print("Error al conectar a la base de datos:", e)

if __name__ == "__main__":
    conectar()