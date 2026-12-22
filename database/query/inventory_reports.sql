-- =========================================
-- 1. CURRENT STOCK REPORT
-- =========================================

-- Displays current stock levels and stock status
-- for every product in the business.
-- contains stock movement history counts.

SELECT  products.product_id,
	products.product_name,
	COALESCE(SUM(stock_movements.quantity),0) AS current_stock,
	COUNT(stock_movements.movement_id) AS movement_count,
	products.reorder_level,
	
	CASE	
		WHEN COALESCE(SUM(stock_movements.quantity),0) < 0 THEN 'Negative stock level'
		WHEN COUNT(stock_movement.movement_id) = 0 THEN 'Zero stock movement'
		WHEN COALESCE(SUM(stock_movements.quantity),0) = 0 THEN 'Out of stock'
		WHEN COALESCE(SUM(stock_movements.quantity),0) <= products.reorder_level THEN 'Reorder required'
		ELSE 'Sufficient stock'

	END AS stock_status
	
	FROM products
	LEFT JOIN stock_movements
		ON products.product_id = stock_movements.product_id

	GROUP BY products.product_id;


-- =========================================
-- 2. PRODUCTS REQUIRING RESTOCKING
-- =========================================

-- Displays only products whose current stock
-- is at or below their reorder level.


	SELECT 
		products.product_id,
		products.product_name,
		COALESCE(SUM(stock_movements.quantity),0) AS current_stock,
		products.reorder_level

		FROM products
		LEFT JOIN stock_movements
			ON products.product_id = stock_movements.product_id

		GROUP BY products.product_id
		HAVING COALESCE(SUM(stock_movements.quantity),0)<= products.reorder_level



-- =========================================
-- 3. INVENTORY MOVEMENT HISTORY
-- =========================================

-- Displays individual stock movements,
-- including product details and movement dates.

SELECT 
	 stock_movements.movement_id,
	 stock_movements.product_id,
	 products.product_name,
	 stock_movements.movement_type,
	 stock_movements.quantity,
	 stock_movements.movement_date,
	 stock_movements.notes

	 FROM stock_movements
	 JOIN products
	 	ON stock_movements.product_id = products.product_id
		   

	 ORDER BY stock_movements.movement_date DESC;	
	 		  

