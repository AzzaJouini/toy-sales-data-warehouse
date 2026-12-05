--##################################################################################
-- DWH MEXICO TOY SALES
--################################################################################## 

--######################################
-- 1. DROP EXISTING TABLES (Clean Start)
--######################################
DROP TABLE IF EXISTS dwh.fact_sales;
DROP TABLE IF EXISTS dwh.dim_product;
DROP TABLE IF EXISTS dwh.dim_store;
DROP TABLE IF EXISTS dwh.dim_period;

--######################################
-- 2. CREATE DB SCHEMA
--######################################
DROP SCHEMA IF EXISTS dwh CASCADE;
CREATE SCHEMA dwh AUTHORIZATION postgres;

--######################################
-- 3. CREATION OF DIMENSION TABLES
--######################################

-- Table: dwh.dim_product
CREATE TABLE dwh.dim_product
(
    product_id integer,
    product_name varchar(100),
    product_category varchar(100),
    product_cost numeric(10,2),  
    product_price numeric(10,2), 
    CONSTRAINT pk_dim_product PRIMARY KEY (product_id)
);

------------------------------------------------------------

-- Table: dwh.dim_store
CREATE TABLE dwh.dim_store
(
    store_id integer,
    store_name varchar(100),
    store_city varchar(100),
    store_location varchar(100),
    store_open_date DATE,
    CONSTRAINT pk_dim_store PRIMARY KEY (store_id)
);

------------------------------------------------------------

-- Table: dwh.dim_period
CREATE TABLE dwh.dim_period
(
    date_id varchar(20),      -- The raw date string from sales.csv
    date_actual DATE,         -- The casted date object
    p_day varchar(10),          -- Derived: dd
    p_month varchar(10),        -- Derived: MM
    p_year varchar(10),         -- Derived: yyyy
    CONSTRAINT pk_dim_period PRIMARY KEY (date_id)
);

--######################################
-- 4. CREATION OF FACT TABLE
--######################################

-- Table: dwh.fact_sales
CREATE TABLE dwh.fact_sales
(
    product_id integer,
    store_id integer,
    date_id varchar(20),      -- Foreign key to dim_period
    units integer,
    revenue numeric(15,2),    -- Calculated: Units * Price
    total_cost numeric(15,2), -- Calculated: Units * Cost
    
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES dwh.dim_product(product_id),
    CONSTRAINT fk_store FOREIGN KEY (store_id) REFERENCES dwh.dim_store(store_id),
    CONSTRAINT fk_period FOREIGN KEY (date_id) REFERENCES dwh.dim_period(date_id)
);

--#################### End of Schema Creation ####################