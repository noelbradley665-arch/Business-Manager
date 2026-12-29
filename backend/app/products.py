from .database import get_connection
from psycopg.rows import dict_row

def get_all_products(): 

	try:
		with get_connection() as connection:
			with connection.cursor(row_factory=dict_row) as cursor:
				cursor.execute("SELECT*FROM products")
				products = cursor.fetchall()
				return products
				

	except Exception as error:
		print(f"Error occured{error}")
		raise


def get_product_by_id(product_id):
	
	try:
		with get_connection() as connection:
			with connection.cursor(row_factory=dict_row) as cursor:
				cursor.execute("SELECT*FROM products WHERE product_id=%s", (product_id,))
				product = cursor.fetchone()
				return product

	except Exception as error:
		print(f"Error occured{error}")
		raise

def create_product(business_id, category_id, product_name, unit_price):
	
	if unit_price < 0:
		raise ValueError("Price cannot be below zero")
	
	if not isinstance(product_name, str):
    		raise ValueError("Product name must be a string")
	
    	if not product_name.strip():
        	raise ValueError("Product name cannot be empty")

	try:
		with get_connection() as connection:
			with connection.cursor(row_factory=dict_row) as cursor:
				cursor.execute("""INSERT INTO products(
						business_id,
						category_id,
						product_name,
						unit_price
						)
				VALUES (%s, %s, %s, %s)
				RETURNING *""",(business_id, category_id, product_name, unit_price,))

				product = cursor.fetchone()
				return product
	
	except Exception as error:
		print(f"Error occured{error}")

if __name__ == "__main__":
	product = create_product(1, 1, "Test product", -500)
	print(product)	
	
