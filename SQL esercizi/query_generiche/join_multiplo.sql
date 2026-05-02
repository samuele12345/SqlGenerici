SELECT users.name AS usr_name, products.name AS prd_name, order_items.quantity AS prd_quantity
FROM users JOIN orders ON
users.id = orders.user_id
JOIN order_items ON 
orders.id = order_items.order_id
JOIN products ON 
order_items.product_id = products.id;

