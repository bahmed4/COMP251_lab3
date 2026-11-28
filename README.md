# Lab 3 - SQL Practice in MySQL Workbench
This lab will meet the following objectives:

1.  Write SQL commands to create database objects such as tables, indexes, and views as well as commands to define access rights to those database objects.

2.  Write SQL commands to insert, update, delete, and retrieve data within the database tables.

## Instructions
For this lab, you will practice writing SQL commands that create tables, insert, delete, update and retrieve data.  Using the ER model below, you will re-create the model in MySQL workbench and insert the data found in the provided text files of this repository.  

![alt text](https://instructorc.github.io/site/slides/database/images/general/table_view.PNG)

You will record your relationships within this readme file.  When writing down the relationships, make sure to adhere to the following bullet points below.

## My Relationships (Bilal Ahmed)
1. A **CLIENT** <ins>has</ins> zero or many **POLICY_LISTS**. A **POLICY_LIST** <ins>belongs to</ins> exactly one **CLIENT**.
2. A **POLICY** <ins>appears in</ins> zero or many **POLICY_LISTS**. A **POLICY_LIST** <ins>refers to</ins> exactly one **POLICY**.
3. A **CLIENT** <ins>holds</ins> zero or many **POLICIES**. A **POLICY** <ins>is held by</ins> zero or many **CLIENTS**. (M:N, resolved by the associative entity **POLICY_LIST**)

Both foreign keys in **POLICY_LIST** use ON DELETE CASCADE, so deleting a CLIENT or POLICY also deletes its POLICY_LIST rows. All columns are NOT NULL, and the CLIENT and POLICY primary keys auto-increment. All commands are in **lab3.sql**.

## Requirements

### Deliverable 1 - Data Definition Language (5 Points)
1 Recreate the database schema identified above.  You can do this one of two ways.  You can use the Modeling tool in Workbench or you can write the SQL commands to create the database and related tables.  Whether you create the database schema using the database modeling tool in MySQL workbench or you create via command line, you will need to provide the commands used to create the database and related tables.  You can include those commands within the file you will use for deliverable 2.  
  1. Make sure all of the relationships are properly configured
  2. Make sure the primary key is specified and auto increments for both the **CLIENT** and **POLICY** table
  3. Make sure all columns in the database are marked as NOT NULL
  4. Enforce that the relationship between **CLIENT** and **POLICY** are strong and enforce cascading if either a **CLIENT** or **POLICY** is deleted.
  5. Include the SQL commands used for creating the database and tables into the file you will use for deliverable 2.

### Deliverable 2 - Data Manipulation Language (10 Points)
Create a file called **lab3.sql** and add the following queries into the file.  You will need to take a screenshot of the rendered output for each command and place a screenshot of your output beneath the example output provided.  Make sure to place a SQL comment above each command identifying the query.  In order to make changes to the data, you may need to change the SQL Editor settings.  You can do this by navigating to EDIT -> SQL Editor -> and unchecking Safe Updates.  It is advised to restart MySQL Workbench after changing this setting.
<br>First, write the SQL commands to insert data into each of the tables. Your insert statements should also be included in the lab3.sql file.  **The data files are listed in the repository for this lab**

1.  Write the SQL command to list all clients and all the columns pertaining to a client.  The intended output is below.
<img src="https://instructorc.github.io/site/slides/database/images/lab3/1.PNG" width="350" alt="output query 1"/>

**My Query 1 SQL and output:**
```sql
SELECT * FROM CLIENT;
```
![My Query 1 output](lab3_q1.png)

2.  Write the SQL command to change client Chris Isaac to Chris Pearson.  No output for this command

**My Query 2 SQL (no output):**
```sql
UPDATE CLIENT
SET client_name = 'Chris Pearson'
WHERE client_name = 'Chris Isaac';
```

3.  Write the SQL command to display all policies that have a policy type of 'Home'.
<img src="https://instructorc.github.io/site/slides/database/images/lab3/3.PNG" width="300" alt="output query 3"/>

**My Query 3 SQL and output:**
```sql
SELECT * FROM POLICY
WHERE policyType = 'Home';
```
![My Query 3 output](lab3_q3.png)

4.  Write the SQL command to display all columns for policies that have yearly terms
<img src="https://instructorc.github.io/site/slides/database/images/lab3/4.PNG" width="300" alt="output query 4"/>

**My Query 4 SQL and output:**
```sql
SELECT * FROM POLICY
WHERE policyTerm = 'yearly';
```
![My Query 4 output](lab3_q4.png)

5.  Write the SQL command that displays the client name, address, and age sorted by age in descending order in the figure below
<img src="https://instructorc.github.io/site/slides/database/images/lab3/5.PNG" width="300" alt="output query 5"/>

**My Query 5 SQL and output:**
```sql
SELECT client_name, client_address, client_age
FROM CLIENT
ORDER BY client_age DESC;
```
![My Query 5 output](lab3_q5.png)

6.  Write the SQL command that calculates the average age of all clients
<img src="https://instructorc.github.io/site/slides/database/images/lab3/6.PNG" width="90" alt="output query 6"/>

**My Query 6 SQL and output:**
```sql
SELECT AVG(client_age) AS 'Average Age'
FROM CLIENT;
```
![My Query 6 output](lab3_q6.png)

7.  Write the SQL command that lists the name and age of clients who are between the ages of 22 and 40
<img src="https://instructorc.github.io/site/slides/database/images/lab3/7.PNG" width="180" alt="output query 7"/>

**My Query 7 SQL and output:**
```sql
SELECT client_name, client_age
FROM CLIENT
WHERE client_age BETWEEN 22 AND 40;
```
![My Query 7 output](lab3_q7.png)

8.  Write the SQL command that lists all home policies that have a policy limit less than or equal to $250,000.
<img src="https://instructorc.github.io/site/slides/database/images/lab3/8.PNG" width="270" alt="output query 8"/>

**My Query 8 SQL and output:**
```sql
-- (policyLimits is VARCHAR, so compare to a number, not text, to compare numerically)
SELECT * FROM POLICY
WHERE policyType = 'Home' AND policyLimits <= 250000;
```
![My Query 8 output](lab3_q8.png)

9.  Write the SQL  command that lists the client's name and address for all addresses that contain 'Featherstone' and order by age in ascending order.
<img src="https://instructorc.github.io/site/slides/database/images/lab3/9.PNG" width="200" alt="output query 9"/>

**My Query 9 SQL and output:**
```sql
SELECT client_name, client_address
FROM CLIENT
WHERE client_address LIKE '%Featherstone%'
ORDER BY client_age ASC;
```
![My Query 9 output](lab3_q9.png)

10.  Write the SQL command that lists the name, address, and age of clients who are age 35 and above and whose address contains the number 8
<img src="https://instructorc.github.io/site/slides/database/images/lab3/10.PNG" width="300" alt="output query 10"/>

**My Query 10 SQL and output:**
```sql
SELECT client_name, client_address, client_age
FROM CLIENT
WHERE client_age >= 35 AND client_address LIKE '%8%';
```
![My Query 10 output](lab3_q10.png)

11.  Write the SQL command that returns the total # of policies offered
<img src="https://instructorc.github.io/site/slides/database/images/lab3/11.PNG" width="80" alt="output query 11"/>

**My Query 11 SQL and output:**
```sql
SELECT COUNT(*) AS 'Total Count'
FROM POLICY;
```
![My Query 11 output](lab3_q11.png)

12.  Write the SQL command that returns the policy type and the total count of policies by type
<img src="https://instructorc.github.io/site/slides/database/images/lab3/12.PNG" width="170" alt="output query 12"/>

**My Query 12 SQL and output:**
```sql
SELECT policyType, COUNT(*) AS 'Count of Policies'
FROM POLICY
GROUP BY policyType
ORDER BY policyType;
```
![My Query 12 output](lab3_q12.png)

13.  Write the SQL command that returns the youngest and oldest client
<img src="https://instructorc.github.io/site/slides/database/images/lab3/13.PNG" width="170" alt="output query 13"/>

**My Query 13 SQL and output:**
```sql
SELECT MIN(client_age) AS 'Youngest Client', MAX(client_age) AS 'Oldest Client'
FROM CLIENT;
```
![My Query 13 output](lab3_q13.png)

14.  Write the SQL command that lists all clients that have a home insurance policy
<img src="https://instructorc.github.io/site/slides/database/images/lab3/14.PNG" width="450" alt="output query 14"/>

**My Query 14 SQL and output:**
```sql
SELECT CLIENT.*, POLICY_LIST.*
FROM CLIENT
INNER JOIN POLICY_LIST ON CLIENT.clientID = POLICY_LIST.CLIENT_clientID
INNER JOIN POLICY ON POLICY_LIST.POLICY_policyID = POLICY.policyID
WHERE POLICY.policyType = 'Home';
```
![My Query 14 output](lab3_q14.png)

15.  Write the SQL command that lists all of the instances of a policy where the client ID is equal to #2
<img src="https://instructorc.github.io/site/slides/database/images/lab3/15.PNG" width="450" alt="output query 15"/>

**My Query 15 SQL and output:**
```sql
SELECT CLIENT.*, POLICY_LIST.*
FROM CLIENT
INNER JOIN POLICY_LIST ON CLIENT.clientID = POLICY_LIST.CLIENT_clientID
WHERE CLIENT.clientID = 2;
```
![My Query 15 output](lab3_q15.png)

### Extra Credit (2 Points)
List all clients along with their respective policies.<br>
<img src="https://instructorc.github.io/site/slides/database/images/lab3/ec.PNG" width="550" alt="output query Extra credit"/>

**My Extra Credit SQL and output:**
```sql
SELECT *
FROM CLIENT
INNER JOIN POLICY_LIST ON CLIENT.clientID = POLICY_LIST.CLIENT_clientID
INNER JOIN POLICY ON POLICY_LIST.POLICY_policyID = POLICY.policyID;
```
![My Extra Credit output](lab3_ec.png)

## Submission Guidelines

For this lab, you will submit 2 items to the repository that has been assigned to you.  The two items that you will need to submit are listed below: 
1. The README.MD file that includes screenshots of the result grid window for each SQL query
   1. Include the image beneath the output image I provide

2. The **lab3.sql** file.  The lab3.sql file should be uploaded to your repository

Once you have completed both of the items above, you will need to submit the link to your repository for lab3 prior to the due date and time listed.  Make sure you receive an email confirmation notifying you that the assignment has been submitted.

## Lab Resources
- [W3 Schools SQL tutorial](https://www.w3schools.com/sql/)
- [Make a ReadMe file Web-based Editor](https://www.makeareadme.com/)
