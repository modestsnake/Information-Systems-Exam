-- Single Structured Query Language Script for Question 3

-- It is good practice to drop tables before creating them to ensure the script can be run multiple times.
-- The order of dropping tables must be correct due to foreign key constraints.

-- DROP TABLE IF EXISTS Appointment;
-- DROP TABLE IF EXISTS Patient;
-- DROP TABLE IF EXISTS Doctor;

-- Q.3.1 write an sql statement to create the patient table
CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100) NOT NULL,
    Patient_Surname VARCHAR(100) NOT NULL,
    Date_of_Birth DATE
);

-- Q.3.2 write an sql statement to create the doctor table
CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY,
    Doctor_Name VARCHAR(100) NOT NULL,
    Doctor_Surname VARCHAR(100) NOT NULL
);

-- Q.3.3 write an sql statement to create the appointment table
CREATE TABLE Appointment (
    Appointment_ID INT PRIMARY KEY,
    Appointment_Date DATE NOT NULL,
    Appointment_Time TIME NOT NULL,
    Duration INT, -- Duration in minutes
    Doctor_ID INT NOT NULL,
    Patient_ID INT NOT NULL,
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID),
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID)
);

-- Q.3.4 write sql statements to insert the following data:

-- Insert data into Patient table
INSERT INTO Patient (Patient_ID, Patient_Name, Patient_Surname, Date_of_Birth) VALUES
(1, 'Debbie', 'Theart', '1980-03-17'),
(2, 'Thomas', 'Duncan', '1976-08-12');

-- Insert data into Doctor table
INSERT INTO Doctor (Doctor_ID, Doctor_Name, Doctor_Surname) VALUES
(1, 'Zintle', 'Nukani'),
(2, 'Ravi', 'Maharaj');

-- Insert data into Appointment table
INSERT INTO Appointment (Appointment_ID, Appointment_Date, Appointment_Time, Duration, Doctor_ID, Patient_ID) VALUES
(1, '2025-01-15', '09:00:00', 15, 2, 1),
(2, '2025-01-18', '15:00:00', 30, 2, 2),
(3, '2025-01-20', '10:00:00', 15, 1, 1),
(4, '2025-01-21', '11:00:00', 15, 2, 1);

-- Q.3.5 write an sql statement to display all the appointments between 2025-01-16 and 2025-01-20 (inclusive)
SELECT *
FROM Appointment
WHERE Appointment_Date BETWEEN '2025-01-16' AND '2025-01-20';

-- Q.3.6 write an sql statement to display the names and surnames of patients with the total number of appointments they have. Sort the results in descending order based on the number of appointments
SELECT
    P.Patient_Name,
    P.Patient_Surname,
    COUNT(A.Appointment_ID) AS Total_Appointments
FROM
    Patient P
JOIN
    Appointment A ON P.Patient_ID = A.Patient_ID
GROUP BY
    P.Patient_ID, P.Patient_Name, P.Patient_Surname
ORDER BY
    Total_Appointments DESC;

-- Q.3.7 create a view that gets list of all the patients who have appointments with the doctor with doctor ID 2 include just the name and surname of the patients in the result, and sort the results in ascending alphabetical order to surname
CREATE VIEW Doctor_Ravi_Patients AS
SELECT DISTINCT
    P.Patient_Name,
    P.Patient_Surname
FROM
    Patient P
JOIN
    Appointment A ON P.Patient_ID = A.Patient_ID
WHERE
    A.Doctor_ID = 2
ORDER BY
    P.Patient_Surname ASC;

-- Optional: Select from the view to show the result
SELECT * FROM Doctor_Ravi_Patients;
