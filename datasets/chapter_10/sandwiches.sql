-- Create the toppings table first (it's referenced by sandwiches)
CREATE TABLE toppings (
    top_id   INT          NOT NULL,
    topping  VARCHAR(50)  NOT NULL,
    PRIMARY KEY (top_id)
);

-- Create the sandwiches table
CREATE TABLE sandwiches (
    sandwich  VARCHAR(50)    NOT NULL,
    price     DECIMAL(5,2)   NOT NULL,
    top_id    INT            NULL,          -- NULL allowed (egg salad has no topping)
    PRIMARY KEY (sandwich),
    CONSTRAINT fk_sandwich_topping
        FOREIGN KEY (top_id) REFERENCES toppings(top_id)
);

-- Create the patrons table
CREATE TABLE patrons (
    customer       VARCHAR(50)   NOT NULL,
    pocket_change  DECIMAL(5,2)  NULL,      -- NULL allowed (Ernest has none)
    PRIMARY KEY (customer)
);

INSERT INTO toppings (top_id, topping) VALUES
    (1, 'mustard'),
    (2, 'mayo'),
    (3, 'ketchup');

INSERT INTO sandwiches (sandwich, price, top_id) VALUES
    ('BLT',        5.80, 2),
    ('roast beef', 8.45, 1),
    ('egg salad',  6.99, NULL),
    ('club',       7.80, 2);

INSERT INTO patrons (customer, pocket_change) VALUES
    ('Priscilla', 6.60),
    ('Adrian',   10.25),
    ('Teddy',     3.88),
    ('Ernest',    NULL);
