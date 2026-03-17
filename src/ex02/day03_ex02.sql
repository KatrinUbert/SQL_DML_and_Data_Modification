WITH tab1 AS (SELECT menu.id AS menu_id
FROM menu
EXCEPT
SELECT person_order.menu_id
FROM person_order)

SELECT menu.pizza_name AS pizza_name, menu.price AS price, pizzeria.name AS pizzeria_name
FROM menu
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id 
JOIN tab1 ON tab1.menu_id = menu.id
ORDER BY 1,2;



