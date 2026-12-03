CREATE DATABASE CompanyDB;
GO
USE CompanyDB;
GO

-- 1) Dept من غير FK للمدير (لسه Emp مش موجود)
CREATE TABLE Dept (
    Dnum INT PRIMARY KEY,
    Dname NVARCHAR(50) NOT NULL,
    MgrSSN INT NULL,
    MgrStartDate DATE
);

-- 2) Emp
CREATE TABLE Emp (
    SSN INT PRIMARY KEY,
    FName NVARCHAR(50) NOT NULL,
    LName NVARCHAR(50) NOT NULL,
    BD DATE,
    Gender CHAR(1),
    Dnum INT NOT NULL FOREIGN KEY REFERENCES Dept(Dnum),
    SuperSSN INT NULL FOREIGN KEY REFERENCES Emp(SSN)
);

-- 3) دلوقتي Emp موجود، نرجع نزوّد FK المدير
ALTER TABLE Dept
ADD CONSTRAINT FK_Dept_Mgr FOREIGN KEY (MgrSSN) REFERENCES Emp(SSN);

-- 4) Multi-valued
CREATE TABLE Dept_Locations (
    Dnum INT FOREIGN KEY REFERENCES Dept(Dnum),
    DLoc NVARCHAR(50),
    PRIMARY KEY (Dnum, DLoc)
);

-- 5) Project
CREATE TABLE Project (
    Pnum INT PRIMARY KEY,
    Pname NVARCHAR(50) NOT NULL,
    City NVARCHAR(50),
    Loc NVARCHAR(50),
    Dnum INT NOT NULL FOREIGN KEY REFERENCES Dept(Dnum)
);

-- 6) Weak entity
CREATE TABLE Dependent (
    ESSN INT FOREIGN KEY REFERENCES Emp(SSN),
    DName NVARCHAR(50),
    BD DATE,
    Gender CHAR(1),
    PRIMARY KEY (ESSN, DName)
);

-- 7) M:M
CREATE TABLE Works_On (
    ESSN INT FOREIGN KEY REFERENCES Emp(SSN),
    Pnum INT FOREIGN KEY REFERENCES Project(Pnum),
    Hours DECIMAL(5,1),
    PRIMARY KEY (ESSN, Pnum)
);

-- ===== البيانات =====
INSERT INTO Dept (Dnum, Dname) VALUES (10,'IT'), (20,'HR'), (30,'Sales');

INSERT INTO Emp VALUES
(1,'Mohamed','Ali',  '1980-01-10','M',10,NULL),
(2,'Sara',   'Hassan','1990-05-02','F',10,1),
(3,'Omar',   'Adel', '1995-07-15','M',10,2),
(4,'Mona',   'Samir','1988-03-20','F',20,1),
(5,'Hany',   'Fathy','1992-11-11','M',30,1),
(6,'Nour',   'Khaled','1998-09-09','F',30,5);

UPDATE Dept SET MgrSSN = 1, MgrStartDate = '2015-01-01' WHERE Dnum = 10;
UPDATE Dept SET MgrSSN = 4, MgrStartDate = '2018-06-01' WHERE Dnum = 20;
UPDATE Dept SET MgrSSN = 5, MgrStartDate = '2019-03-01' WHERE Dnum = 30;

INSERT INTO Dept_Locations VALUES (10,'Cairo'), (10,'Alex'), (20,'Cairo'), (30,'Giza');

INSERT INTO Project VALUES
(100,'Website',       'Cairo','Nasr City',10),
(200,'Mobile App',    'Alex', 'Smouha',   10),
(300,'Hiring System', 'Cairo','Maadi',    20),
(400,'CRM',           'Giza', 'Dokki',    30);

INSERT INTO Dependent VALUES
(1,'Youssef','2010-04-01','M'),
(1,'Laila',  '2013-08-12','F'),
(5,'Karim',  '2018-02-02','M');

INSERT INTO Works_On VALUES
(2,100,20), (3,100,15), (3,200,10), (2,200,5),
(4,300,30), (5,400,10), (6,400,25);
