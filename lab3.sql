-- =========================================================
-- COMP 251 Lab 3 - SQL Practice
-- Bilal Ahmed
-- =========================================================

-- ---------------------------------------------------------
-- Deliverable 1: Create the database and tables (DDL)
-- ---------------------------------------------------------
DROP DATABASE IF EXISTS lab3;
CREATE DATABASE lab3;
USE lab3;

-- CLIENT table (strong entity)
CREATE TABLE CLIENT (
  clientID INT NOT NULL AUTO_INCREMENT,
  client_name VARCHAR(55) NOT NULL,
  client_address VARCHAR(55) NOT NULL,
  client_age INT NOT NULL,
  PRIMARY KEY (clientID)
);

-- POLICY table (strong entity)
CREATE TABLE POLICY (
  policyID INT NOT NULL AUTO_INCREMENT,
  policyType VARCHAR(55) NOT NULL,
  policyTerm VARCHAR(45) NOT NULL,
  policyLimits VARCHAR(100) NOT NULL,
  PRIMARY KEY (policyID)
);

-- POLICY_LIST table (associative entity linking clients and policies)
CREATE TABLE POLICY_LIST (
  CLIENT_clientID INT NOT NULL,
  POLICY_policyID INT NOT NULL,
  PRIMARY KEY (CLIENT_clientID, POLICY_policyID),
  FOREIGN KEY (CLIENT_clientID) REFERENCES CLIENT(clientID)
    ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (POLICY_policyID) REFERENCES POLICY(policyID)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- ---------------------------------------------------------
-- Insert data (IDs are assigned by AUTO_INCREMENT: 1, 2, 3...)
-- ---------------------------------------------------------

-- Insert clients (client_data.txt)
INSERT INTO CLIENT (client_name, client_address, client_age) VALUES
  ('James Clark', '1001 Plymouth Ave', 38),
  ('Leah Nicole', '2401 Chicago Ave. #212', 36),
  ('Silas Alexander', '5012 Humboldt Lane', 22),
  ('Noah Charles', '501 College Ave.', 25),
  ('Chris Isaac', '228 e, 149th st.', 37),
  ('Noah Charles', '501 College Ave.', 25),
  ('Brittney Owens', '321 Thursday Ave.', 42),
  ('Kurt Douglas', '123 Mt. Glenwood', 58),
  ('Areta Farries', '789 Touy Ave.', 62),
  ('Jessica Daniel', '698 Featherstone', 47),
  ('Gary Moore', '698 Featherstone', 48),
  ('Elnora Daniel', '698 Featherstone', 61),
  ('Daniel Moore', '698 Featherstone', 22),
  ('Cheryl Pearson', '228 e, 149th st.', 67);

-- Insert policies (policy_data.txt)
INSERT INTO POLICY (policyType, policyTerm, policyLimits) VALUES
  ('Home', 'yearly', '100000'),
  ('Home', 'yearly', '250000'),
  ('Home', 'yearly', '500000'),
  ('Home', 'yearly', '1000000'),
  ('Home', '6-month', '100000'),
  ('Home', '6-month', '250000'),
  ('Home', '6-month', '500000'),
  ('Home', '6-month', '1000000'),
  ('Car', 'yearly', '60000'),
  ('Car', 'yearly', '120000'),
  ('Car', '6-month', '60000'),
  ('Car', '6-month', '120000');

-- Insert client/policy links (policy_list_data.txt)
INSERT INTO POLICY_LIST (CLIENT_clientID, POLICY_policyID) VALUES
  (2, 1), (9, 1), (13, 1), (2, 4), (5, 4), (8, 5), (14, 6), (11, 7), (1, 8),
  (3, 8), (7, 9), (1, 10), (3, 10), (7, 10), (10, 10), (6, 11), (4, 12);

-- ---------------------------------------------------------
-- Deliverable 2: Queries (DML)
-- ---------------------------------------------------------

-- Query 1: List all clients and all of their columns
SELECT * FROM CLIENT;

-- Query 2: Change client Chris Isaac to Chris Pearson
UPDATE CLIENT
SET client_name = 'Chris Pearson'
WHERE client_name = 'Chris Isaac';

-- Query 3: Display all policies that have a policy type of 'Home'
SELECT * FROM POLICY
WHERE policyType = 'Home';

-- Query 4: Display all columns for policies that have yearly terms
SELECT * FROM POLICY
WHERE policyTerm = 'yearly';

-- Query 5: Client name, address, and age sorted by age in descending order
SELECT client_name, client_address, client_age
FROM CLIENT
ORDER BY client_age DESC;

-- Query 6: Average age of all clients
SELECT AVG(client_age) AS 'Average Age'
FROM CLIENT;

-- Query 7: Name and age of clients between the ages of 22 and 40
SELECT client_name, client_age
FROM CLIENT
WHERE client_age BETWEEN 22 AND 40;

-- Query 8: Home policies with a policy limit less than or equal to $250,000
-- (policyLimits is VARCHAR, so compare to a number, not text, to compare numerically)
SELECT * FROM POLICY
WHERE policyType = 'Home' AND policyLimits <= 250000;

-- Query 9: Name and address for addresses containing 'Featherstone', youngest first
SELECT client_name, client_address
FROM CLIENT
WHERE client_address LIKE '%Featherstone%'
ORDER BY client_age ASC;

-- Query 10: Name, address, and age of clients 35 and older whose address contains 8
SELECT client_name, client_address, client_age
FROM CLIENT
WHERE client_age >= 35 AND client_address LIKE '%8%';

-- Query 11: Total number of policies offered
SELECT COUNT(*) AS 'Total Count'
FROM POLICY;

-- Query 12: Policy type and the total count of policies by type
SELECT policyType, COUNT(*) AS 'Count of Policies'
FROM POLICY
GROUP BY policyType
ORDER BY policyType;

-- Query 13: Youngest and oldest client
SELECT MIN(client_age) AS 'Youngest Client', MAX(client_age) AS 'Oldest Client'
FROM CLIENT;

-- Query 14: All clients that have a home insurance policy
SELECT CLIENT.*, POLICY_LIST.*
FROM CLIENT
INNER JOIN POLICY_LIST ON CLIENT.clientID = POLICY_LIST.CLIENT_clientID
INNER JOIN POLICY ON POLICY_LIST.POLICY_policyID = POLICY.policyID
WHERE POLICY.policyType = 'Home';

-- Query 15: All instances of a policy where the client ID is equal to 2
SELECT CLIENT.*, POLICY_LIST.*
FROM CLIENT
INNER JOIN POLICY_LIST ON CLIENT.clientID = POLICY_LIST.CLIENT_clientID
WHERE CLIENT.clientID = 2;

-- Extra Credit: All clients along with their respective policies
SELECT *
FROM CLIENT
INNER JOIN POLICY_LIST ON CLIENT.clientID = POLICY_LIST.CLIENT_clientID
INNER JOIN POLICY ON POLICY_LIST.POLICY_policyID = POLICY.policyID;
