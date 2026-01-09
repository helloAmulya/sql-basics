

-- practice question : total payment calculation by each method

USE daddycorp;

CREATE TABLE paytm (
customer_id INT NOT NULL,
customer VARCHAR(50),
mode VARCHAR(50),
city VARCHAR(50)
);


INSERT INTO paytm ( customer_id,customer,mode, city)
VALUES 
(101, 'Olivia Barrett', 'Netbanking', 'Portland'),
(102, 'Ethan Sinclair', 'Credit Card', 'Miami'),
(103, 'Maya Hernandez', 'Credit Card', 'Seattle'),
(104, 'Liam Donovan', 'Netbanking', 'Denver'),
(105, 'Sophia Nguyen', 'Credit Card', 'New Orleans'),
(106, 'Caleb Foster', 'Debit Card', 'Minneapolis'),
(107, 'Ava Patel', 'Debit Card', 'Phoenix'),
(108, 'Lucas Carter', 'Netbanking', 'Boston'),
(109, 'Isabella Martinez', 'Netbanking', 'Nashville'),
(110, 'Jackson Brooks', 'Credit Card', 'Boston');

SELECT mode , count(customer) AS numcount
FROM paytm
GROUP BY mode
ORDER BY numcount ASC;
