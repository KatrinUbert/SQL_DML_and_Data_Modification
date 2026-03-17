SELECT menu.pizza_name AS pizza_name, menu.price AS price, pizzeria.name AS pizzeria_name, person_visits.visit_date AS visits_date  
FROM (SELECT * FROM person WHERE name = 'Kate') AS person_name
JOIN person_visits ON person_name.id = person_visits.person_id
JOIN menu ON person_visits.pizzeria_id = menu.pizzeria_id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
WHERE price BETWEEN 800 AND 1000
ORDER BY 1, 2, 3;




