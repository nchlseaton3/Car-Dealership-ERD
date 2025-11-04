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