SELECT u.name, ord.order_date
FROM users u JOIN orders ord
ON u.id = ord.user_id;