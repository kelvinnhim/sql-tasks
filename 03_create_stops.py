import random
from datetime import datetime, timedelta

# Configuration
num_sites = 30
months_back = 6
min_stops = 100
max_stops = 1000

# Calculate date range (past 6 months)
end_date = datetime.now().date()
start_date = end_date - timedelta(days=30 * months_back)

# Open SQL file for writing
with open('03_create_stops.sql', 'w') as f:
    # Write CREATE TABLE statement
    f.write("""-- Create Stops table
CREATE TABLE stops (
    stop_id INTEGER PRIMARY KEY AUTOINCREMENT,
    stop_date DATE NOT NULL,
    site_id INTEGER NOT NULL,
    num_stops INTEGER NOT NULL,
    FOREIGN KEY (site_id) REFERENCES sites(site_id)
);

-- Insert stop records for past 6 months (excluding Sundays)
INSERT INTO stops (stop_date, site_id, num_stops) VALUES\n""")
    
    # Generate data
    current_date = start_date
    records = []
    
    while current_date <= end_date:
        # Skip Sundays (weekday() returns 6 for Sunday)
        if current_date.weekday() != 6:
            # For each site, generate random stops
            for site_id in range(1, num_sites + 1):
                num_stops = random.randint(min_stops, max_stops)
                records.append(f"('{current_date}', {site_id}, {num_stops})")
        
        current_date += timedelta(days=1)
    
    # Write all records (join with commas and newlines)
    f.write(',\n'.join(records))
    f.write(';\n')
    
    print(f"Generated {len(records)} stop records")
    print(f"Date range: {start_date} to {end_date}")
    print(f"SQL file created: 03_create_stops.sql")