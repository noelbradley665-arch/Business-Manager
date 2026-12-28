import os
import psycopg
from dotenv import load_dotenv

load_dotenv()

def get_connection():

	required_variables = [
	    "DB_HOST",
	    "DB_PORT",
	    "DB_NAME",
	    "DB_USER",
	    "DB_PASSWORD"
	]

	missing_variable = []

	for variable in required_variables:
		if not os.getenv(variable,"").strip():
			missing_variable.append(variable)
		

	if missing_variable:
		 raise ValueError(f"Missing variable {missing_variable}")

	connection = psycopg.connect(
		host = os.getenv("DB_HOST"),
		port = os.getenv("DB_PORT"),
		dbname = os.getenv("DB_NAME"),
		user = os.getenv("DB_USER"),
		password = os.getenv("DB_PASSWORD") 

	)
	
	return connection
