WITH tab1 AS (SELECT menu.pizza_name, menu.price, pizzeria.name FROM menu
			  JOIN pizzeria ON menu.pizzeria_id = pizzeria.id),
     tab2 AS (SELECT menu.pizza_name, menu.price, pizzeria.name FROM menu
			  JOIN pizzeria ON menu.pizzeria_id = pizzeria.id)
SELECT tab1.pizza_name AS pizza_name, tab1.name AS pizzeria_name1, tab2.name AS pizzeria_name2, tab2.price AS price
FROM tab1
JOIN tab2 ON tab1.pizza_name = tab2.pizza_name AND tab1.name > tab2.name
WHERE tab1.price = tab2.price
ORDER BY 1;