-- Create Regions table
CREATE TABLE regions (
    region_id INTEGER PRIMARY KEY,
    region_name TEXT NOT NULL,
    region_manager TEXT,
    established_year INTEGER,
    budget REAL
);

-- Insert 4 regions
INSERT INTO regions (region_id, region_name, region_manager, established_year, budget) VALUES
(1, 'Northeast', 'John Smith', 2015, 2500000.00),
(2, 'Southeast', 'Maria Garcia', 2017, 1800000.00),
(3, 'Midwest', 'David Johnson', 2016, 2200000.00),
(4, 'Western', 'Sarah Williams', 2018, 3000000.00);
