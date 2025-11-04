PRAGMA foreign_keys = ON;

-- 1) Core Reference Tables

CREATE TABLE customers(
  id           INTEGER PRIMARY KEY,
  first_name   VARCHAR(50) NOT NULL,
  last_name    VARCHAR(50) NOT NULL,
  phone        VARCHAR(15),
  email        VARCHAR(100) UNIQUE
);

CREATE TABLE salespersons(
  id           INTEGER PRIMARY KEY,
  first_name   VARCHAR(50) NOT NULL,
  last_name    VARCHAR(50) NOT NULL,
  email        VARCHAR(100) UNIQUE,
  phone        VARCHAR(15),
  hire_date    DATE
);

CREATE TABLE cars(
  vin          VARCHAR(20) PRIMARY KEY,
  make         VARCHAR(50) NOT NULL,
  model        VARCHAR(50) NOT NULL,
  year         INTEGER NOT NULL CHECK(year BETWEEN 1980 AND 2025),
  is_new       INTEGER NOT NULL DEFAULT 0,
  mileage      INTEGER DEFAULT 0
);

- 2) Sales / Invoices

CREATE TABLE invoices(
  id              INTEGER PRIMARY KEY,
  car_vin         VARCHAR(20) NOT NULL UNIQUE,
  customer_id     INTEGER NOT NULL,
  salesperson_id  INTEGER NOT NULL,
  sale_date       DATE NOT NULL,
  sale_price      NUMERIC NOT NULL CHECK (sale_price > 0),
  FOREIGN KEY (car_vin)        REFERENCES cars(vin),
  FOREIGN KEY (customer_id)    REFERENCES customers(id),
  FOREIGN KEY (salesperson_id) REFERENCES salespersons(id)
);

-- 3) Service / Maintenance

CREATE TABLE mechanics(
  id           INTEGER PRIMARY KEY,
  first_name   VARCHAR(50) NOT NULL,
  last_name    VARCHAR(50) NOT NULL,
  phone        VARCHAR(15),
  hire_date    DATE,
  ase_cert     INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE service_tickets(
  id           INTEGER PRIMARY KEY,
  car_vin      VARCHAR(20) NOT NULL,
  customer_id  INTEGER NOT NULL,
  opened_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  closed_at    DATETIME,
  odometer     INTEGER,
  notes        VARCHAR(255),
  FOREIGN KEY (car_vin)     REFERENCES cars(vin),
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE work_logs(
  id            INTEGER PRIMARY KEY,
  ticket_id     INTEGER NOT NULL,
  mechanic_id   INTEGER NOT NULL,
  description   VARCHAR(255) NOT NULL,
  hours         REAL NOT NULL CHECK (hours >= 0),
  started_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
  finished_at   DATETIME,
  FOREIGN KEY (ticket_id)   REFERENCES service_tickets(id),
  FOREIGN KEY (mechanic_id) REFERENCES mechanics(id)
);

-- 4) Tables population 5 records

INSERT INTO customers(first_name, last_name, phone, email) VALUES
  ('Nicholas','Eaton','336-555-0101','nicholas@example.com'),
  ('Allan','Ahmed','919-555-0112','allan@example.com'),
  ('Alex','Johnson','980-555-0145','alexj@example.com'),
  ('Maya','Brown','704-555-0199','maya.b@example.com'),
  ('Sam','Lee','828-555-0166','sam.lee@example.com');

INSERT INTO salespersons(first_name,last_name,email,phone,hire_date) VALUES
  ('Allan','Saleh','allan@dealer.com','336-555-0222','2020-02-10'),
  ('Rita','Hernandez','rita@dealer.com','919-555-0333','2021-06-01'),
  ('Marcus','Cole','marcus@dealer.com','980-555-0444','2019-11-20'),
  ('Priya','Patel','priya@dealer.com','704-555-0555','2023-04-15'),
  ('Derek','Wong','derek@dealer.com','828-555-0666','2022-09-05');

INSERT INTO cars(vin, make, model, year, is_new, mileage) VALUES
  ('1HGCM82633A004352','Honda','Accord',2020,0,28500),
  ('1FAFP404X1F192837','Ford','Mustang',2022,1,50),
  ('2T1BURHE0GC612345','Toyota','Corolla',2016,0,72000),
  ('3VW2K7AJ5DM123456','Volkswagen','Jetta',2013,0,110000),
  ('5YJ3E1EA7KF317000','Tesla','Model 3',2019,0,41000),
  ('1N4AL3AP4JC200987','Nissan','Altima',2018,0,65000),
  ('WAUZZZ8V0JA123999','Audi','A3',2018,0,38000);

INSERT INTO invoices(car_vin, customer_id, salesperson_id, sale_date, sale_price) VALUES
  ('1FAFP404X1F192837', 1, 1, '2024-03-10', 38995.00),
  ('1HGCM82633A004352', 2, 2, '2023-11-05', 18950.00),
  ('2T1BURHE0GC612345', 3, 3, '2022-08-22', 12900.00),
  ('5YJ3E1EA7KF317000', 4, 4, '2024-06-02', 32900.00),
  ('1N4AL3AP4JC200987', 5, 5, '2021-12-12', 15990.00);


