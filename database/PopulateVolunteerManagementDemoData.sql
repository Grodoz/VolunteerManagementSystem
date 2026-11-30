/**************************************************************************
 Volunteer Management System
 Demo Data Population Script
**************************************************************************/

SET NOCOUNT ON;

PRINT 'Beginning demo data load...';

--------------------------------------------------------------------------
-- CLEAR EXISTING DATA
--------------------------------------------------------------------------

DELETE FROM Attendance;
DELETE FROM Registrations;
DELETE FROM Events;
DELETE FROM Volunteers;

--------------------------------------------------------------------------
-- VOLUNTEERS
--------------------------------------------------------------------------

INSERT INTO Volunteers
(
    FirstName,
    LastName,
    EmailAddress,
    PhoneNumber
)
VALUES
('Richard','Broyles','richard.broyles@example.org','5015551001'),
('John','Smith','john.smith@example.org','5015551002'),
('Mary','Jones','mary.jones@example.org','5015551003'),
('David','Wilson','david.wilson@example.org','5015551004'),
('Sarah','Brown','sarah.brown@example.org','5015551005'),
('Michael','Taylor','michael.taylor@example.org','5015551006'),
('Jessica','Davis','jessica.davis@example.org','5015551007'),
('Robert','Moore','robert.moore@example.org','5015551008'),
('Jennifer','Clark','jennifer.clark@example.org','5015551009'),
('William','Lewis','william.lewis@example.org','5015551010'),
('Ava','Martin','ava.martin@example.org','5015551011'),
('Sophia','Walker','sophia.walker@example.org','5015551012'),
('Ethan','Hall','ethan.hall@example.org','5015551013'),
('Olivia','Allen','olivia.allen@example.org','5015551014'),
('James','Young','james.young@example.org','5015551015');

--------------------------------------------------------------------------
-- EVENTS
--------------------------------------------------------------------------

INSERT INTO Events
(
    EventName,
    EventDescription,
    EventDate,
    Location,
    Capacity,
    EventStatus,
    CreatedDate
)
VALUES
(
    'Community Food Drive',
    'Collect and distribute food to local families.',
    DATEADD(DAY, 7, GETDATE()),
    'Community Center',
    20,
    'Scheduled',
    GETDATE()
),
(
    'Park Cleanup',
    'Neighborhood park cleanup project.',
    DATEADD(DAY, 14, GETDATE()),
    'Riverside Park',
    15,
    'Scheduled',
    GETDATE()
),
(
    'Blood Drive',
    'Regional blood donation support event.',
    DATEADD(DAY, 21, GETDATE()),
    'Health Center',
    25,
    'Scheduled',
    GETDATE()
),
(
    'Senior Outreach',
    'Volunteer visits and support activities.',
    DATEADD(DAY, 28, GETDATE()),
    'Senior Center',
    12,
    'Scheduled',
    GETDATE()
),
(
    'Holiday Toy Drive',
    'Collection and distribution of toys.',
    DATEADD(DAY, 35, GETDATE()),
    'Civic Hall',
    30,
    'Scheduled',
    GETDATE()
);

--------------------------------------------------------------------------
-- REGISTRATIONS
--------------------------------------------------------------------------

INSERT INTO Registrations
(
    VolunteerId,
    EventId,
    RegistrationDate,
    RegistrationStatus
)
SELECT
    v.VolunteerId,
    e.EventId,
    GETDATE(),
    CASE
        WHEN ABS(CHECKSUM(NEWID())) % 10 < 7
            THEN 'Registered'
        WHEN ABS(CHECKSUM(NEWID())) % 10 < 9
            THEN 'Waitlisted'
        ELSE 'Cancelled'
    END
FROM Volunteers v
CROSS JOIN Events e
WHERE
(
    v.VolunteerId + e.EventId
) % 2 = 0;

--------------------------------------------------------------------------
-- ATTENDANCE
--------------------------------------------------------------------------

INSERT INTO Attendance
(
    VolunteerId,
    EventId,
    AttendanceDate,
    HoursServed,
    AttendanceStatus
)
SELECT
    r.VolunteerId,
    r.EventId,
    GETDATE(),
    CAST(
        (ABS(CHECKSUM(NEWID())) % 8) + 1
        AS DECIMAL(5,2)
    ),
    CASE
        WHEN ABS(CHECKSUM(NEWID())) % 10 < 8
            THEN 'Present'
        WHEN ABS(CHECKSUM(NEWID())) % 10 < 9
            THEN 'Excused'
        ELSE 'Absent'
    END
FROM Registrations r
WHERE r.RegistrationStatus = 'Registered';

--------------------------------------------------------------------------
-- ATTENDANCE EXCEPTIONS FOR DASHBOARD TESTING
--------------------------------------------------------------------------

UPDATE TOP (1) Attendance
SET
    AttendanceStatus = 'Present',
    HoursServed = 0;

UPDATE TOP (1) Attendance
SET
    HoursServed = 13
WHERE HoursServed > 0;

--------------------------------------------------------------------------
-- VOLUNTEER DATA QUALITY ISSUES
--------------------------------------------------------------------------

UPDATE Volunteers
SET EmailAddress = NULL
WHERE VolunteerId = 5;

UPDATE Volunteers
SET PhoneNumber = '123'
WHERE VolunteerId = 7;

--------------------------------------------------------------------------
-- SUMMARY
--------------------------------------------------------------------------

PRINT 'Demo data load completed.';

SELECT COUNT(*) AS VolunteerCount
FROM Volunteers;

SELECT COUNT(*) AS EventCount
FROM Events;

SELECT COUNT(*) AS RegistrationCount
FROM Registrations;

SELECT COUNT(*) AS AttendanceCount
FROM Attendance;
