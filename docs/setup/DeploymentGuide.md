# Deployment Guide

## Volunteer Management System

### ASP.NET Core MVC | Entity Framework Core | SQL Server

---

# Purpose

This guide provides instructions for deploying and running the Volunteer Management System in a local development environment.

The application supports:

- Volunteer Management
- Event Management
- Registration Management
- Attendance Tracking
- Data Quality Monitoring
- Reporting & Analytics

---

# Prerequisites

## Software Requirements

Install the following:

### Visual Studio

- Visual Studio Community Edition
- ASP.NET and Web Development workload

### SQL Server

One of the following:

- SQL Server Express
- SQL Server Developer Edition
- SQL Server LocalDB

### SQL Server Management Studio (SSMS)

Used for:

- Database creation
- Script execution
- Data validation
- Query testing

### Git

Used for:

- Repository cloning
- Source control

---

# Source Code Installation

## Clone Repository

```bash
git clone https://github.com/yourusername/VolunteerManagementSystem.git
```

Open solution in:

```text
Visual Studio
```

---

# Database Creation

## Option 1 - Create Database in SSMS

Create database:

```sql
CREATE DATABASE VolunteerManagement;
GO
```

Verify database exists:

```sql
SELECT name
FROM sys.databases
WHERE name = 'VolunteerManagement';
```

---

# Configure Connection String

Open:

```text
appsettings.json
```

Example:

```json
{
  "ConnectionStrings": {
    "VolunteerManagementConnection":
      "Server=(localdb)\\MSSQLLocalDB;Database=VolunteerManagement;Trusted_Connection=True;MultipleActiveResultSets=true"
  }
}
```

Adjust values if using another SQL Server instance.

---

# Database Objects

Create the following tables:

## Volunteers

Stores volunteer information.

Key fields:

```text
VolunteerId
FirstName
LastName
EmailAddress
PhoneNumber
```

---

## Events

Stores event information.

Key fields:

```text
EventId
EventName
EventDate
Capacity
EventStatus
```

---

## Registrations

Stores volunteer registration records.

Key fields:

```text
RegistrationId
VolunteerId
EventId
RegistrationStatus
```

---

## Attendance

Stores attendance and volunteer hours.

Key fields:

```text
AttendanceId
VolunteerId
EventId
HoursServed
AttendanceStatus
```

---

# Database Constraints

Verify the following constraints exist.

## Volunteers

### Unique Email Address

```sql
UNIQUE (EmailAddress)
```

---

## Registrations

### Foreign Keys

```sql
VolunteerId → Volunteers

EventId → Events
```

### Unique Registration

```sql
UNIQUE (VolunteerId, EventId)
```

---

## Attendance

### Foreign Keys

```sql
VolunteerId → Volunteers

EventId → Events
```

### Unique Attendance

```sql
UNIQUE (VolunteerId, EventId)
```

### Hours Validation

```sql
0 <= HoursServed <= 24
```

---

# Load Demo Data

Run:

```text
PopulateVolunteerManagementDemoData.sql
```

This script populates:

- Volunteers
- Events
- Registrations
- Attendance

and creates sample operational data for dashboards and reports.

---

# Build Application

In Visual Studio:

```text
Build
→ Rebuild Solution
```

Expected Result:

```text
Build Succeeded
```

---

# Run Application

From Visual Studio:

```text
Debug
→ Start Without Debugging
```

or

```text
F5
```

Expected Result:

```text
Home Dashboard loads successfully.
```

---

# Functional Verification

Verify the following modules load.

## Home Dashboard

```text
/
```

Expected:

```text
Volunteer metrics

Registration metrics

Attendance metrics
```

---

## Volunteers

```text
/Volunteers
```

Expected:

```text
Volunteer list visible
```

---

## Events

```text
/Events
```

Expected:

```text
Event list visible
```

---

## Registrations

```text
/Registrations
```

Expected:

```text
Registration dashboard visible
```

Verify:

- Registration summary cards
- Capacity alert card
- Registration filters

---

## Attendance

```text
/Attendance
```

Expected:

```text
Attendance records visible
```

Verify:

- Volunteer dropdown
- Event dropdown
- Attendance status dropdown

---

## Reports

```text
/Reports/VolunteerHours
```

Expected:

```text
Volunteer Hours Leaderboard
```

Verify:

- Rankings load
- Total hours displayed
- Attendance totals displayed

---

## Data Quality Dashboard

```text
/DataQuality
```

Expected:

```text
Duplicate Email Metrics

Missing Email Metrics

Invalid Phone Metrics

Quality Score
```

---

# Troubleshooting

## Database Connection Failure

Symptoms:

```text
Cannot connect to database
```

Resolution:

- Verify SQL Server running
- Verify connection string
- Verify database exists

Reference:

```text
DatabaseConnectivityFailure.md
```

---

## Registration Failure

Symptoms:

```text
Unable to register volunteer
```

Reference:

```text
VolunteerRegistrationFailure.md
```

---

## Reporting Discrepancies

Symptoms:

```text
Volunteer hours incorrect
```

Reference:

```text
AttendanceReportingDiscrepancy.md
```

---

## Data Quality Issues

Symptoms:

```text
Dashboard metrics incorrect
```

Reference:

```text
DataQualityDashboardInvestigation.md
```

---

# Validation Checklist

## Application

- [ ] Home page loads
- [ ] Volunteers page loads
- [ ] Events page loads
- [ ] Registrations page loads
- [ ] Attendance page loads
- [ ] Reports page loads
- [ ] Data Quality Dashboard loads

## Database

- [ ] Database exists
- [ ] Tables created
- [ ] Constraints present
- [ ] Demo data loaded

## Reporting

- [ ] Volunteer Hours Leaderboard loads
- [ ] Dashboard metrics display correctly
- [ ] Capacity alerts display correctly
- [ ] Attendance exceptions display correctly

---

# Deployment Success Criteria

Deployment is considered successful when:

- Application launches successfully
- Database connectivity verified
- All modules accessible
- Dashboards display expected values
- Reports execute successfully
- No critical errors present

Result:

```text
Volunteer Management System Ready for Use
```
