CREATE DATABASE HRM;
GO
USE HRM;

CREATE TABLE Departments (
    Id VARCHAR(20) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    Description NVARCHAR(100)
);

CREATE TABLE Employees (
    Id VARCHAR(20) PRIMARY KEY,
    Name NVARCHAR(100),
    Salary DECIMAL(18,2),
    DeptId VARCHAR(20),
    FOREIGN KEY (DeptId) REFERENCES Departments(Id)
);

INSERT INTO Departments VALUES
('D01','HR','Human Resources'),
('D02','IT','Information Technology'),
('D03','MK','Marketing');
GO