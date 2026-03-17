INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT DISTINCT generate_series(MAX((SELECT COUNT(id) FROM person_order))+2, MAX((SELECT COUNT(id) FROM person_order))+ MAX(person.id)+1, 1), 
generate_series(1, MAX(person.id),1), 
(SELECT DISTINCT id FROM menu WHERE pizza_name = 'greek pizza'), '2022-02-25'::date 
FROM person
ORDER BY 1
