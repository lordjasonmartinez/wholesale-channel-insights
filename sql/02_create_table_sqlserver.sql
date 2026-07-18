CREATE TABLE wholesale_customers_transformed (
    id INT PRIMARY KEY,
    channel INT,
    region INT,
    channel_label VARCHAR(20),
    region_label VARCHAR(20),
    fresh INT,
    milk INT,
    grocery INT,
    frozen INT,
    detergents_paper INT,
    delicassen INT,
    gasto_total INT
);