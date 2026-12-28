from backend.app.database import get_connection

connection=get_connection()

print("database connection successful")

connection.close()
