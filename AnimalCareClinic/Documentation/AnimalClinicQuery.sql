--CREATE DATABASE AnimalCareDB;
--GO
--USE AnimalCareDB;
--GO

-- Users & Roles
CREATE TABLE Roles (
    RoleId INT IDENTITY PRIMARY KEY,
    RoleName NVARCHAR(50) NOT NULL
);

CREATE TABLE Users (
    UserId INT IDENTITY PRIMARY KEY,
    UserName NVARCHAR(100),
    Email NVARCHAR(100) UNIQUE,
    PasswordHash NVARCHAR(255),
    RoleId INT FOREIGN KEY REFERENCES Roles(RoleId)
);

-- Pet Owners
CREATE TABLE Owners (
    OwnerId INT IDENTITY PRIMARY KEY,
    FullName NVARCHAR(100),
    Phone NVARCHAR(20),
    Email NVARCHAR(100),
    Address NVARCHAR(200)
);

-- Animals (patients)
CREATE TABLE Animals (
    AnimalId INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100),
    Species NVARCHAR(50),
    Age INT,
    OwnerId INT FOREIGN KEY REFERENCES Owners(OwnerId)
);

-- Veterinarians
CREATE TABLE Veterinarians (
    VetId INT IDENTITY PRIMARY KEY,
    FullName NVARCHAR(100),
    Specialty NVARCHAR(100),
    Phone NVARCHAR(20),
    Email NVARCHAR(100),
    Availability NVARCHAR(100)
);

-- Appointments
CREATE TABLE Appointments (
    ApptId INT IDENTITY PRIMARY KEY,
    AnimalId INT FOREIGN KEY REFERENCES Animals(AnimalId),
    OwnerId INT FOREIGN KEY REFERENCES Owners(OwnerId),
    VetId INT FOREIGN KEY REFERENCES Veterinarians(VetId),
    ApptDate DATETIME,
    Status NVARCHAR(20),
    Notes NVARCHAR(500)
);
