-- Haddii database-ku jiro, tirtir
IF DB_ID('assigmentc') IS NOT NULL
DROP DATABASE assigmentc;
GO

-- Samee database
CREATE DATABASE assigmentc;
GO

USE assigmentc;
GO

-- Tourists
CREATE TABLE Tourists (
    TouristId INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20) NOT NULL,
    Country VARCHAR(50) NOT NULL
);
GO

-- Destinations
CREATE TABLE Destinations (
    DestinationId INT IDENTITY(1,1) PRIMARY KEY,
    DestinationName VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Description VARCHAR(255) NOT NULL,
    EntryFee DECIMAL(10,2) NOT NULL CHECK (EntryFee >= 0),
    CONSTRAINT UQ_Destinations_Name_Location UNIQUE (DestinationName, Location)
);
GO

-- Hotels
CREATE TABLE Hotels (
    HotelId INT IDENTITY(1,1) PRIMARY KEY,
    HotelName VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    DestinationId INT NOT NULL,
    CONSTRAINT UQ_Hotels_Name_Location_Phone_Destination UNIQUE (HotelName, Location, Phone, DestinationId),
    FOREIGN KEY (DestinationId)
    REFERENCES Destinations(DestinationId)
);
GO

-- Bookings
CREATE TABLE Bookings (
    BookingId INT IDENTITY(1,1) PRIMARY KEY,
    TouristId INT NOT NULL,
    DestinationId INT NOT NULL,
    BookingDate DATE NOT NULL,
    NumberOfVisitors INT NOT NULL CHECK (NumberOfVisitors >= 1),
    CONSTRAINT UQ_Bookings_Tourist_Destination_Date UNIQUE (TouristId, DestinationId, BookingDate),
    FOREIGN KEY (TouristId)
    REFERENCES Tourists(TouristId),
    FOREIGN KEY (DestinationId)
    REFERENCES Destinations(DestinationId)
);
GO

-- Tourists Data
INSERT INTO Tourists
(FullName, Email, Phone, Country)
VALUES
('Ahmed Ali','ahmed@gmail.com','0612345678','Somalia'),
('Amina Hassan','amina@gmail.com','0623456789','Kenya'),
('Mohamed Yusuf','mohamed@gmail.com','0634567890','Ethiopia'),
('Fatima Omar','fatima@gmail.com','0645678901','Djibouti'),
('Abdirahman Noor','abdi@gmail.com','0656789012','Uganda');

-- Destinations Data
INSERT INTO Destinations
(DestinationName, Location, Description, EntryFee)
VALUES
('Liido Beach','Mogadishu','Beautiful beach in Mogadishu',10.00),
('Jazeera Beach','Mogadishu','Popular tourist beach',15.00),
('Laas Geel','Hargeisa','Ancient cave paintings',20.00),
('Daallo Mountain','Sanaag','Famous mountain attraction',25.00),
('Bakaara Market','Mogadishu','Largest market in Somalia',5.00);

-- Hotels Data
INSERT INTO Hotels
(HotelName, Location, Phone, DestinationId)
VALUES
('Jazeera Palace Hotel','Mogadishu','0611111111',2),
('Peace Hotel','Mogadishu','0612222222',1),
('Hargeisa Hotel','Hargeisa','0613333333',3),
('Daallo Resort','Sanaag','0614444444',4),
('City Plaza Hotel','Mogadishu','0615555555',5);

-- Bookings Data
INSERT INTO Bookings
(TouristId, DestinationId, BookingDate, NumberOfVisitors)
VALUES
(1,1,'2026-06-01',2),
(2,2,'2026-06-05',4),
(3,3,'2026-06-10',1),
(4,4,'2026-06-15',3),
(5,5,'2026-06-20',5);

-- Display Data
SELECT * FROM Tourists;
SELECT * FROM Destinations;
SELECT * FROM Hotels;
SELECT * FROM Bookings;
