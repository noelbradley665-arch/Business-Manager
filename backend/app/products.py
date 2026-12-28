from .database import get_connection

def get_all_products(): 
	connection = get_connection()
	cursor = connection.cursor()

	try:
		cursor.execute("SELECT * FROM products")
		products = cursor.fetchall()
		return products

	except Exception as error:
		print(f"Error just occured{error}")
		raise

	finally:
		cursor.close()
		connection.close()


if __name__ == "__main__":
    products = get_all_products()
    print(products)
