CREATE INDEX part_city_age
ON users(city, premium_users)
WHERE city = 'Milano' AND premium_users = true;

SELECT * FROM users
WHERE city = 'Milano' AND premium_users = true;