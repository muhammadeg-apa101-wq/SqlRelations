create database Shop

use Shop

create table Countries(
Id int primary key identity(1,1),
[Name] nvarchar(50)
)

create table Cities(
Id int primary key identity(1,1),
[Name] nvarchar(50),
CountryId int,
foreign key (CountryId) references Countries(Id)
)

create table Employees(
Id int primary key identity(1,1),
[Name] nvarchar(50),
Surname nvarchar(50),
Age int,
Salary decimal(10,2),
Position nvarchar(50),
isDeleted bit,
CityId int,
foreign key (CityId) references Cities(Id)
)

INSERT INTO Countries(Name)
VALUES ('Azerbaijan'), ('Turkey'), ('Germany');

INSERT INTO Cities(Name, CountryId)
VALUES ('Baku', 1), ('Ganja', 1), ('Istanbul', 2), ('Berlin', 3);

INSERT INTO Employees(Name,Surname,Age,Salary,Position,IsDeleted,CityId)
VALUES 
('Ali','Aliyev',30,2500,'Developer',0,1),
('Nigar','Mammadova',26,1800,'Reseption',0,2),
('Orxan','Huseynov',40,3000,'Manager',1,1),
('Aysel','Karimova',22,2200,'Reseption',1,3);

SELECT 
    e.Name,
    e.Surname,
    c.Name AS City,
    co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id;

SELECT 
    e.Name,
    e.Surname,
    co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
WHERE e.Salary > 2000;

SELECT 
    c.Name AS City,
    co.Name AS Country
FROM Cities c
JOIN Countries co ON c.CountryId = co.Id;

SELECT 
    e.Name,
    e.Surname,
    e.Age,
    e.Salary,
    e.Position,
    e.IsDeleted,
    c.Name AS City,
    co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
WHERE e.Position = 'Reseption';

SELECT 
    e.Name,
    e.Surname,
    c.Name AS City,
    co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
WHERE e.IsDeleted = 1;