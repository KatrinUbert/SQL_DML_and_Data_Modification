WITH tab1 AS (SELECT pizzeria.name AS pizzeria_name, gender
		   FROM pizzeria 
		   JOIN menu ON menu.pizzeria_id = pizzeria.id
		   JOIN person_order ON person_order.menu_id = menu.id
		   JOIN person ON person_order.person_id = person.id
		    )
(SELECT tab1.pizzeria_name FROM tab1 WHERE gender = 'female'
 EXCEPT 
 SELECT tab1.pizzeria_name FROM tab1 WHERE gender = 'male')
 UNION 
 (SELECT tab1.pizzeria_name FROM tab1 WHERE gender = 'male'
 EXCEPT 
 SELECT tab1.pizzeria_name FROM tab1 WHERE gender = 'female')
 ORDER BY 1;
