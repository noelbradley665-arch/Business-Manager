-- ============================================
-- BUSINESS MANAGER: SAMPLE DATA
-- ============================================

-- 1. BUSINESSES
-- Insert sample businesses here

	INSERT INTO businesses(business_name)
	VALUES ('Siafu home'), ('Urban styles');


-- 2. BRANCHES
-- Insert sample branches here

	INSERT INTO branches (business_id, branch_name)
	VALUES (1, 'Nairobi Branch'),
		(2, 'Nairobi Branch');


-- 3. CATEGORIES
-- Insert sample categories here

	INSERT INTO categories (business_id, category_name)
	VALUES	(1, 'Bedding'),
		(1, 'Curtains'),
		(1, 'Home Decor'),
		(2, 'Shirts'),
		(2, 'Trousers'),
		(2, 'Accessories')


-- 4. PRODUCTS
-- Insert sample products here


	INSERT INTO products (
	    business_id,
	    category_id,
	    product_name,
	    unit_price,
	    reorder_level,
	    is_active
	)
	VALUES
	    (1, 1, 'Cotton bedsheet set', 3500.00, 5, TRUE),
	    (1, 2, 'Blackout curtains', 2800.00, 5, TRUE),
	    (1, 3, 'Woven wall basket', 1500.00, 5, TRUE),
	    (2, 4, 'Oxford shirt', 2000.00, 5, TRUE),
	    (2, 5, 'Slim fit trousers', 2500.00, 5, TRUE),
	    (2, 6, 'Leather belt', 1200.00, 5, TRUE),
	    (1, 1, 'Linen duvet cover', 4200.00, 5, TRUE);
	

-- 5. INVOICES
-- Insert sample invoices here

	INSERT INTO invoices (branch_id)
	VALUES
    	(1),
    	(2),
    	(1),
    	(2);


-- 6. INVOICE ITEMS
-- Insert sample invoice items here

	
	INSERT INTO invoice_items (
	    invoice_id,
	    product_id,
	    quantity,
	    unit_price
	)
	VALUES
	    (1, 1, 2, 3500.00),
	    (1, 2, 1, 2800.00),

	    (2, 4, 3, 2000.00),
	    (2, 6, 2, 1200.00),

    	(3, 7, 1, 4200.00),
    	(3, 3, 2, 1500.00),

    	(4, 5, 2, 2500.00),
    	(4, 6, 1, 1200.00);


-- 7. STOCK MOVEMENTS
-- Insert sample stock movements here
	
	INSERT INTO stock_movements (
	    product_id,
	    movement_type,
	    quantity,
	    notes	
	)
	VALUES
	    (1, 'opening_stock', 20, 'Initial stock received'),
	    (2, 'opening_stock', 15, 'Initial stock received'),
	    (3, 'opening_stock', 10, 'Initial stock received'),
	    (4, 'opening_stock', 30, 'Initial stock received'),
	    (5, 'opening_stock', 25, 'Initial stock received'),
	    (6, 'opening_stock', 40, 'Initial stock received'),
	    (7, 'opening_stock', 12, 'Initial stock received'),

	    (1, 'sale', -2, 'Stock sold through invoice 1'),
	    (2, 'sale', -1, 'Stock sold through invoice 1'),
	    (4, 'sale', -3, 'Stock sold through invoice 2'),
	    (6, 'sale', -2, 'Stock sold through invoice 2'),
	    (7, 'sale', -1, 'Stock sold through invoice 3'),
	    (3, 'sale', -2, 'Stock sold through invoice 3'),
	    (5, 'sale', -2, 'Stock sold through invoice 4'),
	    (6, 'sale', -1, 'Stock sold through invoice 4');
