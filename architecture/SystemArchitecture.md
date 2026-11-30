# System Architecture

## Volunteer Management System

### ASP.NET Core MVC | Entity Framework Core | SQL Server

---

# Purpose

This document describes the technical architecture, major components, database structure, data flow, and operational design of the Volunteer Management System.

The architecture was designed to support:

- Volunteer Management
- Event Management
- Registration Processing
- Attendance Tracking
- Data Quality Monitoring
- Reporting & Analytics
- Application Support Operations

---

# Architectural Overview

The Volunteer Management System uses a traditional three-tier architecture.

```text
Presentation Layer
        │
        ▼
Business Logic Layer
        │
        ▼
Data Access Layer
        │
        ▼
SQL Server Database
```

---

# High-Level Architecture

```text
+----------------------+
|      Web Browser     |
+----------+-----------+
           |
           ▼
+----------------------+
| Razor Views          |
| Bootstrap UI         |
+----------+-----------+
           |
           ▼
+----------------------+
| MVC Controllers      |
| ASP.NET Core MVC     |
+----------+-----------+
           |
           ▼
+----------------------+
| Entity Framework     |
| Core                 |
+----------+-----------+
           |
           ▼
+----------------------+
| SQL Server Database  |
+----------------------+
```

---

# Technology Stack

## Presentation Layer

### Technologies

- Razor Views
- Bootstrap 5
- HTML5
- CSS3

### Responsibilities

- User Interface
- Data Presentation
- Dashboard Visualization
- User Navigation

---

## Application Layer

### Technologies

- ASP.NET Core MVC
- C#

### Responsibilities

- Business Rule Enforcement
- Validation Logic
- Dashboard Processing
- Workflow Management

---

## Data Access Layer

### Technologies

- Entity Framework Core
- LINQ

### Responsibilities

- Data Retrieval
- Data Persistence
- Query Execution
- Relationship Management

---

## Database Layer

### Technologies

- SQL Server
- Transact-SQL

### Responsibilities

- Data Storage
- Referential Integrity
- Constraint Enforcement
- Index Management

---

# Application Components

## Volunteer Management Module

### Responsibilities

- Create Volunteers
- Update Volunteer Information
- Delete Volunteers
- Maintain Contact Information

### Primary Entity

```text
Volunteer
```

---

## Event Management Module

### Responsibilities

- Create Events
- Manage Capacity
- Track Event Status
- Support Registration Processing

### Primary Entity

```text
VolunteerEvents
```

---

## Registration Management Module

### Responsibilities

- Event Registration
- Capacity Validation
- Duplicate Registration Prevention
- Registration Status Tracking

### Primary Entity

```text
Registration
```

---

## Attendance Management Module

### Responsibilities

- Record Attendance
- Track Volunteer Hours
- Attendance Validation
- Attendance Exception Monitoring

### Primary Entity

```text
Attendance
```

---

## Reporting Module

### Responsibilities

- Volunteer Hours Leaderboard
- Attendance Metrics
- Registration Metrics
- Performance Reporting

---

## Data Quality Module

### Responsibilities

- Data Profiling
- Exception Detection
- Quality Monitoring
- Dashboard Metrics

---

# Database Architecture

## Entity Relationship Diagram

```text
Volunteers
----------
VolunteerId (PK)

        │
        │
        ▼

Registrations
-------------
RegistrationId (PK)

VolunteerId (FK)

EventId (FK)

        ▲
        │
        │

Events
------
EventId (PK)



Attendance
----------
AttendanceId (PK)

VolunteerId (FK)

EventId (FK)
```

---

# Entity Relationships

## Volunteer → Registration

Relationship:

```text
One-to-Many
```

A volunteer may register for multiple events.

---

## Event → Registration

Relationship:

```text
One-to-Many
```

An event may have multiple volunteers registered.

---

## Volunteer → Attendance

Relationship:

```text
One-to-Many
```

A volunteer may have multiple attendance records.

---

## Event → Attendance

Relationship:

```text
One-to-Many
```

An event may have multiple attendance records.

---

# Business Workflow Architecture

## Volunteer Registration Process

```text
Volunteer Created
        │
        ▼
Event Created
        │
        ▼
Registration Created
        │
        ▼
Capacity Validation
        │
        ▼
Registration Saved
```

---

## Attendance Process

```text
Volunteer Registered
        │
        ▼
Attendance Recorded
        │
        ▼
Hours Entered
        │
        ▼
Reporting Updated
```

---

# Dashboard Architecture

## Registration Dashboard

Provides:

- Registration Totals
- Registration Status Metrics
- Capacity Alerts

---

## Attendance Dashboard

Provides:

- Attendance Totals
- Volunteer Hours
- Attendance Exceptions

---

## Data Quality Dashboard

Provides:

- Missing Email Detection
- Invalid Phone Detection
- Duplicate Registration Monitoring
- Data Quality Score

---

# Data Quality Controls

## Uniqueness Controls

### Volunteer Email

```text
Unique Email Address
```

Implementation:

```sql
UNIQUE INDEX
```

---

### Registration Uniqueness

```text
VolunteerId + EventId
```

Implementation:

```sql
UNIQUE INDEX
```

---

### Attendance Uniqueness

```text
VolunteerId + EventId
```

Implementation:

```sql
UNIQUE INDEX
```

---

# Referential Integrity Controls

## Registrations

```text
VolunteerId → Volunteers

EventId → Events
```

Implementation:

```sql
Foreign Keys
```

---

## Attendance

```text
VolunteerId → Volunteers

EventId → Events
```

Implementation:

```sql
Foreign Keys
```

---

# Validation Controls

## Attendance Hours

```text
0 - 24 Hours
```

Implementation:

```sql
CHECK Constraint
```

---

## Registration Status

Allowed Values:

```text
Registered

Waitlisted

Cancelled
```

Implementation:

```sql
CHECK Constraint
```

---

## Attendance Status

Allowed Values:

```text
Present

Absent

Excused
```

Implementation:

```sql
CHECK Constraint
```

---

# Reporting Architecture

## Volunteer Hours Leaderboard

Data Source:

```text
Attendance
```

Calculations:

```text
SUM(HoursServed)

COUNT(EventsAttended)
```

Output:

```text
Volunteer Rankings
```

---

# Operational Monitoring Architecture

## Capacity Alerts

Purpose:

```text
Identify events reaching
80% capacity.
```

---

## Attendance Exceptions

Purpose:

Identify:

```text
Present with Zero Hours

Excessive Hours

Attendance Without Registration

Missing Status
```

---

# Application Support Architecture

Support capabilities include:

- Incident Management
- Root Cause Analysis
- Dashboard Monitoring
- Capacity Monitoring
- Data Quality Validation

Supporting artifacts:

```text
Runbooks

Test Cases

Test Summary

Incident Management Process
```

---

# Security Considerations

Current Version:

```text
Local Development Environment
```

Future Enhancements:

- Authentication
- Authorization
- Audit Logging
- Role-Based Access Control

---

# Scalability Considerations

Potential future enhancements:

- REST APIs
- Azure Deployment
- Advanced Reporting
- Notification Services
- Volunteer Self-Service Portal

---

# Architecture Summary

The Volunteer Management System demonstrates:

- ASP.NET Core MVC Architecture
- Entity Framework Core
- SQL Server Relational Design
- Data Quality Controls
- Reporting & Analytics
- Application Support Processes
- Systems Analysis Practices

The architecture supports both operational processing and analytical reporting while maintaining data quality through database and application-level controls.
