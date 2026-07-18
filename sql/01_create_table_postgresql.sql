CREATE TABLE wholesale_customers_raw (
    id SERIAL PRIMARY KEY,
    channel INTEGER,
    region INTEGER,
    fresh INTEGER,
    milk INTEGER,
    grocery INTEGER,
    frozen INTEGER,
    detergents_paper INTEGER,
    delicassen INTEGER
);