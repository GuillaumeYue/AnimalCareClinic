USE AnimalCareDB;
GO

-- Roles
INSERT INTO Roles (RoleName)
VALUES 
('Admin'),
('Veterinarian'),
('Receptionist');
GO

-- Users
INSERT INTO Users (UserName, Email, PasswordHash, RoleId)
VALUES
('Alice Admin', 'alice.admin@clinic.com', 'admin123', 1),
('Victor Vet',  'victor.vet@clinic.com',  'vet123',   2),
('Rachel Rec',  'rachel.rec@clinic.com',  'rec123',   3);
GO

-- Owners
INSERT INTO Owners (FullName, Phone, Email, Address)
VALUES
('John Doe',       '514-111-1111', 'john.doe@mail.com',       '123 Maple St, Montreal'),
('Emma Watson',    '514-222-2222', 'emma.watson@mail.com',    '45 Queen St, Laval'),
('David Chen',     '514-333-3333', 'david.chen@mail.com',     '78 King Ave, Brossard'),
('Sophie Tremblay','514-444-4444', 'sophie.tremblay@mail.com','22 Rue Sherbrooke, Montreal');
GO

-- Animals
INSERT INTO Animals (Name, Species, Age, OwnerId)
VALUES
('Bella', 'Dog', 5, 1),
('Milo',  'Cat', 3, 2),
('Kiki',  'Bird', 2, 3),
('Rocky', 'Dog', 4, 4),
('Luna',  'Cat', 1, 1);
GO

-- Veterinarians
INSERT INTO Veterinarians (FullName, Specialty, Phone, Email, Availability)
VALUES
('Dr. Sarah Green', 'General Care', '514-555-0101', 'sarah.green@clinic.com', 'Mon-Fri 09:00–17:00'),
('Dr. James Brown', 'Surgery',      '514-555-0102', 'james.brown@clinic.com', 'Tue-Sat 10:00–18:00'),
('Dr. Olivia White','Dentistry',    '514-555-0103', 'olivia.white@clinic.com','Mon,Wed,Fri 09:00–15:00');
GO

-- Appointments
INSERT INTO Appointments (AnimalId, OwnerId, VetId, ApptDate, Status, Notes)
VALUES
(1, 1, 1, '2025-11-10 10:00:00', 'Scheduled', 'Regular checkup for Bella'),
(2, 2, 2, '2025-11-11 14:30:00', 'Scheduled', 'Vaccination for Milo'),
(3, 3, 3, '2025-11-12 11:00:00', 'Completed', 'Beak trimming for Kiki'),
(4, 4, 1, '2025-11-13 16:00:00', 'Cancelled', 'Owner called to reschedule'),
(5, 1, 2, '2025-11-14 09:00:00', 'Scheduled', 'Dental check for Luna');
GO
