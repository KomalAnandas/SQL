SHOW DATABASES;

create database BankingDB;

use BankingDB;

CREATE TABLE Customers
(
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

Drop table Customers;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);


drop table Accounts;
CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

drop table Accounts;
CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

describe Branches;

ALTER TABLE Branches
modify BranchID int Primary key;

drop table Branches;
CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

drop table AccountBranches;

CREATE TABLE Loan(
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

alter table Customers
add DateOfBirth date;

describe Customers;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);


ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

ALTER TABLE Accounts
add constraint fk_accounts_customer foreign key(CustomerID) references Customers(CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;

CREATE TABLE Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);
ALTER TABLE Accounts
ADD BranchID INT;

ALTER TABLE Accounts
ADD CONSTRAINT fk_accounts_Branches
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

ALTER TABLE Accounts
DROP FOREIGN KEY fk_accounts_Branches;
ALTER TABLE Accounts
DROP COLUMN BranchID;

ALTER TABLE Accounts
ADD Account_ID INT PRIMARY KEY;

alter table Transactions
add Account_ID int;


ALTER TABLE Transactions
RENAME COLUMN Account_ID TO Accounts_ID;

ALTER TABLE Transactions
ADD CONSTRAINT fk_Transactions_Accounts
FOREIGN KEY (Accounts_ID)
REFERENCES Accounts(Accounts_ID);

desc Loan;

alter table Loan
Add CustomerID int;

alter table Loan
add constraint fk_Loan_Customer
foreign key (CustomerID)
references Customers(CustomerID);


insert into Customers(CustomerID,FirstName,LastName,Email,Phone,DateOfBirth) values
(101,"Rahul","Sharma","Rahul@gmail.com",9856325698,"1998-04-15");

select * from Accounts;

describe Accounts;

insert into Accounts(Accounts_ID, CustomerID, AccountType, Balance) VALUES
(201,101,'Savings',25000);

SET SQL_SAFE_UPDATES=0;
UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;


select * from Customers
where CustomerID = 101;

update Customers
set Email ="Rahul@gmail.com"
where CustomerID = 101;

SELECT * FROM Customers
WHERE CustomerID = 101;


UPDATE Accounts
SET Balance = 30000
WHERE Accounts_ID = 201;

select * from Accounts;

select * from Customers;

select * from Loan;



select * from Branches;


describe Branches;

USE BankingDB;

INSERT INTO Accounts
(Accounts_ID, CustomerID, AccountType, Balance, BranchID)
VALUES
(202, 102, 'Current', 45000, 2),
(203, 103, 'Savings', 35000, 3),
(204, 104, 'Current', 55000, 4),
(205, 105, 'Savings', 6500, 5);

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(1, 'Pune Branch', 'Shivaji Nagar, Pune', '9876543210'),
(2, 'Mumbai Branch', 'Andheri, Mumbai', '9876543211'),
(3, 'Nashik Branch', 'College Road, Nashik', '9876543212'),
(4, 'Solapur Branch', 'Railway Lines, Solapur', '9876543213'),
(5, 'Kolhapur Branch', 'Rajarampuri, Kolhapur', '9876543214');

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth, AccountCreationDate)
VALUES
(105, 'Neha', 'Sharma', 'neha@gmail.com', '9999999995', '2001-06-18', '2026-12-05'),
(102, 'Priya', 'Patil', 'priya@gmail.com', '9999999992', '1999-08-15', '2026-12-02'),
(103, 'Amit', 'Kulkarni', 'amit@gmail.com', '9999999993', '1997-03-20', '2026-12-03'),
(104, 'Sneha', 'Joshi', 'sneha@gmail.com', '9999999994', '2000-11-25', '2026-12-04');

INSERT INTO Loan
(LoanID, LoanAmount, InterestRate, StartDate, EndDate, CustomerID)
VALUES
(501, 200000, 8.5, '2026-01-01', '2031-01-01', 101),
(502, 350000, 9.0, '2026-02-01', '2031-02-01', 102),
(503, 150000, 7.5, '2026-03-01', '2030-03-01', 103),
(504, 500000, 8.0, '2026-04-01', '2032-04-01', 104),
(505, 250000, 9.5, '2026-05-01', '2031-05-01', 105);

INSERT INTO Transactions
(TransactionID, TransactionDate, Amount, TransactionType, Accounts_ID)
VALUES
(301, '2026-12-01', 5000, 'Deposit', 201),
(302, '2026-12-02', 3000, 'Withdrawal', 202),
(303, '2026-12-03', 7000, 'Deposit', 203),
(304, '2026-12-04', 2000, 'Withdrawal', 204),
(305, '2026-12-05', 10000, 'Deposit', 205);

delete from Transactions
WHERE TransactionID = 302;

select * from Transactions;

delete from Accounts
where Accounts_ID = 202;

select * from Accounts;

delete from Transactions
where TransactionID = 302;

delete from Accounts
where Accounts_ID = 202;

select * from Customers;

select FirstName,LastName,Email,Phone
from Customers;

select * from Accounts;

select Accounts_ID,AccountType,Balance
from Accounts;

select * from Accounts
where AccountType = "Savings";


select * from Accounts
where Balance > 25000;


select * from Transactions
where Amount Between 5000 and 20000;

select * from Customers
where CustomerID in (101,102,103);

select * from Customers
where FirstName LIKE 'R%';

select * from Accounts;

select * from Accounts
where Balance < 15000;

select * from Transactions
where Amount Between 1000 and 10000;

select * from Customers
where CustomerID in (104,105);

select * from Customers
where FirstName LIKE 'S%';

select * from Customers
ORDER BY FirstName ASC;

select * from Accounts
ORDER BY Balance DESC;

select distinct AccountType from Accounts;

select * from Accounts
order by Balance desc
LIMIT 3;

select * from Transactions
limit 5 offset 2;

select * from Transactions;

select * from Customers
order by LastName desc;

select * from Transactions
order by Amount desc
limit 5;

select * from Transactions;

select distinct TransactionType
from Transactions;

select * from Accounts
limit 4 offset 3;

select * from Accounts;

select * from Customers
where Phone is not null;

SELECT *
FROM Customers
WHERE Email IS NOT NULL;

select * from Customers
where email is null;

SELECT * FROM Accounts
WHERE Balance IS NOT NULL;

SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

SELECT
    TransactionID,
    TransactionDate,
    Amount,
    TransactionType,
    CASE
        WHEN Amount >= 10000 THEN 'High Transaction'
        WHEN Amount >= 5000 THEN 'Medium Transaction'
        ELSE 'Low Transaction'
    END AS TransactionCategory
FROM Transactions;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

SELECT
    CustomerID,
    Accounts_ID,
    Balance,
    RANK() OVER (ORDER BY Balance DESC) AS CustomerRank
FROM Accounts;

SELECT
    Accounts_ID,
    CustomerID,
    Balance,
    SUM(Balance) OVER (ORDER BY Accounts_ID) AS RunningTotal
FROM Accounts;

SELECT
    TransactionID,
    TransactionDate,
    Amount,
    MAX(Amount) OVER () AS MaximumTransactionAmount
FROM Transactions;
	
SELECT *
FROM Customers
WHERE FirstName LIKE 'A%';

SELECT *
FROM Customers
WHERE Email LIKE '%gmail%';

SELECT *
FROM Customers
WHERE LastName LIKE '%kar';
 
 select * 
 from Customers
 where FirstName LIKE 'R%';
 
 SELECT *
FROM Customers
WHERE Email LIKE '%yahoo%';

SELECT *
FROM Customers
WHERE LastName LIKE '%P';

SELECT * FROM Customers
WHERE Phone LIKE '%99';

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,105);

select * from Accounts
where AccountType in("Savings","Current");

select * from Accounts;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

SELECT *
FROM Customers
WHERE CustomerID IN (103,104);

SELECT *
FROM Accounts
WHERE Accounts_ID IN (201,202,203);

SELECT *
FROM Customers
ORDER BY LastName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY AccountType DESC;

select * from Transactions;

SELECT *
FROM Transactions
ORDER BY Amount DESC;

select * from Customers;

select * from Customers
order by DateOfBirth asc;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

SELECT *
FROM Transactions
ORDER BY Amount DESC
LIMIT 3;

SELECT *
FROM Customers
LIMIT 4;

SELECT *
FROM Accounts
LIMIT 3 OFFSET 2;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC
LIMIT 5;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit','Withdrawal')
ORDER BY TransactionDate DESC;

select * from customers;

SELECT
FirstName,
UPPER(FirstName) AS UpperCaseName
FROM customers;

SELECT
FirstName,
LOWER(FirstName) AS LowerCaseName
FROM customers;

SELECT
FirstName,
LENGTH(FirstName) AS NameLength
FROM customers;

SELECT
FirstName,
LEFT(FirstName,3) AS Initials
FROM customers;

SELECT 
CONCAT(FirstName,' - ',LastName) AS FullName
FROM customers;

SELECT ROUND(1256.75) AS Rounded_Value;

SELECT CEIL(1256.25) AS Ceiling_Value;

SELECT FLOOR(1256.75) AS Floor_Value;

SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;

select * from customers;

SELECT CURDATE(); 

SELECT NOW();

SELECT
CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

select * from Loan;

select LoanID,CustomerID,LoanAmount, 
Rank() over(order by LoanAmount Desc) as Loan_Rank 
from Loan;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    DENSE_RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loan;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loan;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loan;

SELECT
    LoanID, CustomerID,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loan;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loan;

SELECT
    LoanID, CustomerID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loan;

#-------------------------------------------------------------LAB 8 ------------------------------------------------------------------------

select * from Accounts;
select * from Transactions;

SELECT a.Accounts_ID,a.AccountType , a.Balance , t.TransactionID,t.TransactionDate,t.TransactionType,t.Amount
	from Accounts a
Inner join Transactions t
on a.Accounts_ID=t.Accounts_ID;

SELECT a.Accounts_ID,a.AccountType , a.Balance , t.TransactionID,t.TransactionDate,t.TransactionType,t.Amount
	from Accounts a
Left join Transactions t
on a.Accounts_ID=t.Accounts_ID;

SELECT a.Accounts_ID,a.AccountType , a.Balance , t.TransactionID,t.TransactionDate,t.TransactionType,t.Amount
	from Accounts a
Inner join Transactions t
on a.Accounts_ID=t.Accounts_ID
where t.TransactionType = "Deposit";

SELECT a.Accounts_ID,a.AccountType , a.Balance , t.TransactionID,t.TransactionDate,t.TransactionType,t.Amount
	from Accounts a
Inner join Transactions t
on a.Accounts_ID=t.Accounts_ID
where a.Balance > 30000
order by a.Balance desc;


select avg(Amount) from Transactions;

select * from Transactions
where Amount > (select avg(amount) from Transactions);

select Accounts_ID,AccountType,Balance,CustomerID
from Accounts
where Balance >
(
		select avg(Balance)
        from Accounts
)
order by Balance desc;

select Accounts_ID,AccountType,Balance,CustomerID
from Accounts
where Accounts_ID in 
( select Accounts_ID
	from Transactions
    where TransactionType ='Deposit');


select * from Transactions;
select Accounts_ID,AccountType,Balance,CustomerID
from Accounts
where balance=(select max(balance) from Accounts);

CREATE VIEW High_Balance_Accounts AS
SELECT
    Accounts_ID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > 30000;

select * from High_Balance_Accounts;

CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT a.Accounts_ID,a.AccountType,a.Balance,a.CustomerID,t.TransactionID,t.TransactionType,T.TransactionDate,t.Amount
from Accounts a
inner join Transactions t
on a.Accounts_ID=t.Accounts_ID
where a.Balance > 30000;