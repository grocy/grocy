CREATE TRIGGER cascade_recipe_removal AFTER DELETE ON recipes
BEGIN
	DELETE FROM recipes_pos
	WHERE recipe_id = OLD.id;

	DELETE FROM recipes_nestings
	WHERE recipe_id = OLD.id;

	DELETE FROM userfield_values
	WHERE object_id = OLD.id
		AND field_id IN (SELECT id FROM userfields WHERE entity = 'recipes');
END;

/*
	This is basically the same as in trigger "cascade_recipe_removal"
	Run it once to clean up old data
*/
DELETE FROM recipes_pos
WHERE recipe_id NOT IN (SELECT id FROM recipes);

DELETE FROM recipes_nestings
WHERE recipe_id NOT IN (SELECT id FROM recipes);

DELETE FROM userfield_values
WHERE object_id NOT IN (SELECT id FROM recipes)
	AND field_id IN (SELECT id FROM userfields WHERE entity = 'recipes');

/*
	This is basically the same as in trigger "cascade_product_removal"
	Run it once to clean up old data
*/
DELETE FROM stock
WHERE product_id NOT IN (SELECT id FROM products);

DELETE FROM stock_log
WHERE product_id NOT IN (SELECT id FROM products);

DELETE FROM product_barcodes
WHERE product_id NOT IN (SELECT id FROM products);

DELETE FROM quantity_unit_conversions
WHERE product_id NOT IN (SELECT id FROM products);

DELETE FROM recipes_pos
WHERE product_id NOT IN (SELECT id FROM products);

UPDATE recipes
SET product_id = NULL
WHERE product_id NOT IN (SELECT id FROM products);

DELETE FROM meal_plan
WHERE product_id NOT IN (SELECT id FROM products)
	AND type = 'product';

DELETE FROM shopping_list
WHERE product_id NOT IN (SELECT id FROM products);

DELETE FROM userfield_values
WHERE object_id NOT IN (SELECT id FROM products)
	AND field_id IN (SELECT id FROM userfields WHERE entity = 'products');
