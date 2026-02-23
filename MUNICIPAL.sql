9.1 Database Creation 
CREATE DATABASE MunicipalTaxDB; 
USE MunicipalTaxDB; 
 
9.2 Table Creation 
Taxpayer Table 
CREATE TABLE Taxpayer ( 
  Taxpayer_ID INT PRIMARY KEY, 
  Name VARCHAR(50) NOT NULL, 
  Address VARCHAR(100) NOT NULL, 
  Contact_No VARCHAR(15) UNIQUE 
); 
 
Property Table 
CREATE TABLE Property ( 
  Property_ID INT PRIMARY KEY, 
  Taxpayer_ID INT, 
  Property_Type VARCHAR(30) NOT NULL, 
  Location VARCHAR(50), 
  FOREIGN KEY (Taxpayer_ID) REFERENCES Taxpayer(Taxpayer_ID) 
); 
 
Tax_Type Table 
CREATE TABLE Tax_Type ( 
  Tax_ID INT PRIMARY KEY, 
  Tax_Name VARCHAR(30) NOT NULL, 
  Rate DECIMAL(5,2) NOT NULL 
); 
 
Payment Table 
CREATE TABLE Payment ( 
  Payment_ID INT PRIMARY KEY, 
  Property_ID INT, 
  Tax_ID INT, 
  Amount DECIMAL(10,2) NOT NULL, 
  Payment_Date DATE, 
  Status VARCHAR(10) CHECK (Status IN ('Paid', 'Pending')), 
  FOREIGN KEY (Property_ID) REFERENCES Property(Property_ID), 
  FOREIGN KEY (Tax_ID) REFERENCES Tax_Type(Tax_ID) 
); 
 
 
9.3 Data Insertion 
INSERT INTO Taxpayer VALUES 
(1, 'Amit Kulkarni', 'Ulhasnagar', '9876543210'), 
(2, 'Sneha Patil', 'Kalyan', '9123456789'), 
(3, 'Rahul Mehta', 'Thane', '9988776655'), 
17 
 
(4, 'Pooja Sharma', 'Dombivli', '9090909090'), 
(5, 'Nikhil Joshi', 'Ambernath', '9555444333'); 
 
INSERT INTO Property VALUES 
(101, 1, 'Residential', 'Section 5'), 
(102, 2, 'Commercial', 'Market Area'), 
(103, 3, 'Residential', 'Station Road'), 
(104, 4, 'Commercial', 'Industrial Zone'), 
(105, 5, 'Residential', 'Housing Colony'); 
 
INSERT INTO Tax_Type VALUES 
(201, 'Property Tax', 10.50), 
(202, 'Water Tax', 5.25), 
(203, 'Professional Tax', 2.75), 
(204, 'Sanitation Tax', 3.00), 
(205, 'Fire Safety Tax', 1.50); 
 
INSERT INTO Payment VALUES 
(301, 101, 201, 5000.00, '2025-01-15', 'Paid'), 
(302, 102, 202, 3200.00, '2025-01-20', 'Pending'), 
(303, 103, 203, 1800.00, '2025-01-18', 'Paid'), 
(304, 104, 204, 2500.00, '2025-01-22', 'Pending'), 
(305, 105, 205, 1200.00, '2025-01-25', 'Paid'); 
 
9.4 Data Retrieval Queries 
SELECT Name, Property_Type, Tax_Name, Amount, Status 
FROM Taxpayer 
JOIN Property ON Taxpayer.Taxpayer_ID = Property.Taxpayer_ID 
JOIN Payment ON Property.Property_ID = Payment.Property_ID 
JOIN Tax_Type ON Payment.Tax_ID = Tax_Type.Tax_ID; 
 
9.5 Advanced Queries 
GROUP BY – Total Collection by Tax Type 
SELECT Tax_Name, SUM(Amount) AS Total_Collection 
FROM Payment 
JOIN Tax_Type ON Payment.Tax_ID = Tax_Type.Tax_ID 
GROUP BY Tax_Name; 
 
HAVING – Tax Types with Collection Above 4000 
SELECT Tax_Name, SUM(Amount) AS Total_Collection 
FROM Payment 
JOIN Tax_Type ON Payment.Tax_ID = Tax_Type.Tax_ID 
GROUP BY Tax_Name 
HAVING SUM(Amount) > 4000; 
 
HAVING SUM(Amount) > 4000; 
SELECT Name 
FROM Taxpayer 
WHERE Taxpayer_ID IN ( 
18 
 
  SELECT Taxpayer_ID 
  FROM Property 
  WHERE Property_ID IN ( 
    SELECT Property_ID 
    FROM Payment 
    WHERE Status = 'Pending' 
  ) 
); 
 
9.6 View Creation 
CREATE VIEW Tax_Report_View AS 
SELECT Name, Property_Type, Tax_Name, Amount, Status 
FROM Taxpayer 
JOIN Property ON Taxpayer.Taxpayer_ID = Property.Taxpayer_ID 
JOIN Payment ON Property.Property_ID = Payment.Property_ID 
JOIN Tax_Type ON Payment.Tax_ID = Tax_Type.Tax_ID;