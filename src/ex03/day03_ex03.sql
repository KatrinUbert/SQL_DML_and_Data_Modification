WITH tab1 AS (SELECT pizzeria.name AS pizzeria_name, gender
		   FROM pizzeria 
		   JOIN person_visits ON person_visits.pizzeria_id = pizzeria.id
		   JOIN person ON person_visits.person_id = person.id)
(SELECT tab1.pizzeria_name FROM tab1 WHERE gender = 'female'
 EXCEPT ALL
 SELECT tab1.pizzeria_name FROM tab1 WHERE gender = 'male')
 UNION ALL
 (SELECT tab1.pizzeria_name FROM tab1 WHERE gender = 'male'
 EXCEPT ALL
 SELECT tab1.pizzeria_name FROM tab1 WHERE gender = 'female')
 ORDER BY 1;
