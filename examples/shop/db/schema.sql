CREATE TABLE products (
    id uuid PRIMARY KEY,
    name text NOT NULL
);

-- One row per checkout.
CREATE TABLE orders (
    id uuid PRIMARY KEY,
    currency char(3) NOT NULL,
    total numeric(12, 2) NOT NULL DEFAULT 0,
    status text NOT NULL DEFAULT 'open',
    customer_email text
);
