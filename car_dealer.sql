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

SELECT * FROM cars