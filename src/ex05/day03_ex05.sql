    WITH tab1 AS (SELECT person_visits.pizzeria_id, pizzeria.name
 FROM person_visits
 JOIN person ON person_visits.person_id = person.id
 JOIN pizzeria ON person_visits.pizzeria_id = pizzeria.id
 WHERE person.name = 'Andrey'),

tab2 AS (SELECT pizzeria.id, pizzeria.name 
 FROM person_order
 JOIN person ON person_order.person_id = person.id
 JOIN menu ON menu.id = person_order.menu_id
 JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
 WHERE person.name = 'Andrey')
 
 SELECT tab1.name AS pizzeria_name
 FROM tab1
 EXCEPT
 SELECT tab2.name
 FROM tab2
 ORDER BY 1;
