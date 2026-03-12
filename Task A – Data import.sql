
-- Creating the Weather table 
CREATE TABLE weather ( 
	Weather_id SERIAL PRIMARY KEY, 
	Row INTEGER, Time TIMESTAMP, 
	TemperatureC REAL, 
	DewpointC REAL, 
	PressurehPa REAL, 
	WindDirection TEXT, 
	WindDirectionDegrees INTEGER, 
	WindSpeedKMH REAL, 
	WindSpeedGustKMH REAL, 
	Humidity INTEGER, 
	HourlyPrecipMM REAL, 
	dailyrainMM REAL
);

 ALTER TABLE weather
 DROP COLUMN Row

-- Creating the capital bikes table 
CREATE TABLE bikers (
	Duration INTEGER,
    Start_date TIMESTAMP,
    End_date TIMESTAMP,
    Start_station_number INTEGER,
    Start_station_name TEXT,
    End_station_number INTEGER,
    End_station_name TEXT,
    Bike_number TEXT,
    Member_type TEXT
);

ALTER TABLE bikers
ADD COLUMN trip_id SERIAL PRIMARY KEY

SELECT * FROM bikers

-- Describe the quality control checks you performed in developing the script.

-- 1. Checks on the raw data (before importing)

-- Verified that the CSV columns names match with the created table SQL columns names 
-- Checked the timestamp format and noticed it initially was in US format that POstgres dont support and then i changed the timestamp to ensure postgres supported it.
-- Checked the raw file if the numeric fields(Duration, TemperatureC, WindDirectionDegrees among others)contained valid numbers and didnt contain any different values
-- checked the file for any empty columns and remove those columns deemed not useful for our project 

-- 2. Checks on the table structure (schema validation)
-- Matched the table columns with the CSV file headers
-- Changed timestamp to MDY so postgres can read the datatype
-- Removed the row column after noticing that its not unique and wont be needed for our project
-- Matched the table data types based on the values in the CSV. 

-- 3. Checks during and after the import (process validation)
-- Ensured table names and CSV columns aligned for smoooth importing 
-- Ran SELECT queries to ensure row counts matched the CSV
-- Checked and ensure the Primary key auto-increment sequnetially 























