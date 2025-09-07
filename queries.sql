-- Join the two tables so that every column from both tables appears in the output
SELECT o.id AS owner_id,
       o.first_name,
       o.last_name,
       v.id AS vehicle_id,
       v.make,
       v.model,
       v.year,
       v.price,
       v.owner_id
FROM owners o
FULL OUTER JOIN vehicles v ON o.id = v.owner_id
ORDER BY o.id NULLS FIRST;

-- Count the number of cars for each owner. Display the owners first_name, last_name and count of vehicles
SELECT o.first_name,
       o.last_name,
       COUNT(v.*) AS count
FROM owners o
LEFT JOIN vehicles v ON o.id = v.owner_id
GROUP BY o.first_name, o.last_name
ORDER BY o.first_name;

-- Count the number of cars for each owner and display the average price for each owner's cars
-- Only display results for owners with more than 1 vehicle and an average price greater than 10000
SELECT o.first_name,
       o.last_name,
       ROUND(AVG(v.price))::INTEGER AS average_price,
       COUNT(v.*) AS count
FROM owners o
JOIN vehicles v ON o.id = v.owner_id
GROUP BY o.first_name, o.last_name
HAVING COUNT(*) > 1 AND AVG(v.price) > 10000
ORDER BY average_price DESC;