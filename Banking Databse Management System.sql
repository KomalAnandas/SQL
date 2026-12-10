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
ADD Account_ID INT PRIMARY KEY;

alter table Transactions
add Account_ID int;

ALTER TABLE Transactions
ADD CONSTRAINT fk_Transactions_Accounts
FOREIGN KEY (Account_ID)
REFERENCES Accounts(Account_ID);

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
