SELECT u.name FROM users u
WHERE NOT EXISTS(
	SELECT 1
	FROM orders ord
	WHERE u.id = ord.user_id
)


