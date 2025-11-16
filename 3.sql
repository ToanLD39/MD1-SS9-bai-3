CREATE INDEX idx_products_category_id_clustered ON Products(category_id);

CLUSTER Products USING idx_products_category_id_clustered;

CREATE INDEX idx_products_price_nonclustered ON Products(price);

EXPLAIN SELECT * FROM Products WHERE category_id = 1 ORDER BY price;
