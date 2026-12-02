USE shop_db;

-- 1. Analyse d'une recherche sur une colonne NON indexée (status)
EXPLAIN SELECT * FROM orders WHERE status = 'delivered';

-- 2. Analyse d'une recherche sur une colonne INDEXÉE (customer_id - clé étrangère)
EXPLAIN SELECT * FROM orders WHERE customer_id = 1;