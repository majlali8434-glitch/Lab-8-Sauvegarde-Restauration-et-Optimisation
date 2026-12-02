-- etape 7 de lab 8 :
USE shop_db;

-- 1. Analyse d'une recherche sur une colonne NON indexée (status)
EXPLAIN SELECT * FROM orders WHERE status = 'delivered';

-- 2. Analyse d'une recherche sur une colonne INDEXÉE (customer_id - clé étrangère)
EXPLAIN SELECT * FROM orders WHERE customer_id = 1;

-- etape 8 de lab 8 :
USE shop_db;

-- 1. Création d'un index sur la colonne status de la table orders
CREATE INDEX idx_orders_status ON orders(status);

-- 2. Vérification de la liste des index de la table orders
SHOW INDEX FROM orders;

-- 3. Nouvelle analyse EXPLAIN après création de l'index
EXPLAIN SELECT * FROM orders WHERE status = 'delivered';
