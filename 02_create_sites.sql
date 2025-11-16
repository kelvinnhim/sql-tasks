-- Create Sites table
CREATE TABLE sites (
    site_id INTEGER PRIMARY KEY,
    site_name TEXT NOT NULL,
    region_id INTEGER NOT NULL,
    site_address TEXT,
    site_capacity INTEGER,
    site_manager TEXT,
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- Insert 30 sites (distributed across 4 regions)
INSERT INTO sites (site_id, site_name, region_id, site_address, site_capacity, site_manager) VALUES
-- Northeast region (region_id = 1) - 8 sites
(1, 'Boston Hub', 1, '123 Harbor St, Boston, MA', 500, 'Emily Chen'),
(2, 'New York Central', 1, '456 Broadway, New York, NY', 800, 'Michael Torres'),
(3, 'Philadelphia Station', 1, '789 Market St, Philadelphia, PA', 450, 'Rachel Green'),
(4, 'Hartford Depot', 1, '321 Main St, Hartford, CT', 350, 'James Wilson'),
(5, 'Portland Terminal', 1, '654 Ocean Ave, Portland, ME', 300, 'Sarah Miller'),
(6, 'Albany Center', 1, '987 State St, Albany, NY', 400, 'David Kim'),
(7, 'Providence Hub', 1, '147 Hope St, Providence, RI', 380, 'Lisa Anderson'),
(8, 'Burlington Facility', 1, '258 Church St, Burlington, VT', 280, 'Chris Martinez'),

-- Southeast region (region_id = 2) - 7 sites
(9, 'Atlanta Gateway', 2, '111 Peachtree St, Atlanta, GA', 750, 'Marcus Johnson'),
(10, 'Miami Port', 2, '222 Ocean Dr, Miami, FL', 650, 'Sofia Rodriguez'),
(11, 'Charlotte Depot', 2, '333 Trade St, Charlotte, NC', 550, 'Kevin Brown'),
(12, 'Nashville Center', 2, '444 Music Row, Nashville, TN', 480, 'Amanda White'),
(13, 'Jacksonville Hub', 2, '555 Bay St, Jacksonville, FL', 520, 'Robert Taylor'),
(14, 'Raleigh Station', 2, '666 Fayetteville St, Raleigh, NC', 420, 'Jennifer Lee'),
(15, 'Birmingham Terminal', 2, '777 20th St, Birmingham, AL', 390, 'William Davis'),

-- Midwest region (region_id = 3) - 8 sites
(16, 'Chicago Central', 3, '888 Michigan Ave, Chicago, IL', 900, 'Daniel Garcia'),
(17, 'Detroit Hub', 3, '999 Woodward Ave, Detroit, MI', 600, 'Michelle Robinson'),
(18, 'Minneapolis Station', 3, '101 Nicollet Mall, Minneapolis, MN', 580, 'Andrew Clark'),
(19, 'St. Louis Depot', 3, '202 Market St, St. Louis, MO', 490, 'Jessica Lewis'),
(20, 'Indianapolis Center', 3, '303 Meridian St, Indianapolis, IN', 510, 'Brian Walker'),
(21, 'Milwaukee Terminal', 3, '404 Wisconsin Ave, Milwaukee, WI', 460, 'Nicole Hall'),
(22, 'Columbus Hub', 3, '505 Broad St, Columbus, OH', 530, 'Timothy Allen'),
(23, 'Kansas City Facility', 3, '606 Main St, Kansas City, MO', 440, 'Laura Young'),

-- Western region (region_id = 4) - 7 sites
(24, 'Los Angeles Port', 4, '707 Harbor Blvd, Los Angeles, CA', 1000, 'Carlos Hernandez'),
(25, 'San Francisco Bay', 4, '808 Market St, San Francisco, CA', 850, 'Patricia King'),
(26, 'Seattle Gateway', 4, '909 Pike St, Seattle, WA', 720, 'Matthew Wright'),
(27, 'Phoenix Hub', 4, '1010 Central Ave, Phoenix, AZ', 640, 'Elizabeth Scott'),
(28, 'Denver Center', 4, '1111 16th St, Denver, CO', 680, 'Joshua Green'),
(29, 'Las Vegas Terminal', 4, '1212 Las Vegas Blvd, Las Vegas, NV', 590, 'Stephanie Adams'),
(30, 'Portland West', 4, '1313 SW Broadway, Portland, OR', 560, 'Ryan Baker');