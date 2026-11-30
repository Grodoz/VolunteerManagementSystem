# Volunteer Management System

### ASP.NET Core MVC | Entity Framework Core | SQL Server | Data Quality Monitoring

A portfolio project demonstrating the complete software lifecycle, including:

- Software Development
- Systems Analysis
- Application Support
- Data Quality Management
- Database Design
- Reporting & Analytics
- Testing & Validation
- Operational Support Documentation

---

# Overview

The Volunteer Management System (VMS) is a web-based application designed to support volunteer organizations by managing:

- Volunteers
- Events
- Registrations
- Attendance
- Volunteer Hours
- Operational Dashboards
- Data Quality Monitoring

The project was developed to showcase both technical development skills and operational support capabilities typically required in Application Support, Systems Analysis, and Information Quality roles.

---

# Business Problem

Many volunteer organizations rely on spreadsheets, email communication, and manual processes to manage volunteers and events.

These approaches often lead to:

- Duplicate records
- Missing contact information
- Registration errors
- Attendance tracking issues
- Inaccurate reporting
- Limited operational visibility

The Volunteer Management System addresses these challenges through centralized management, automated validation, and data quality monitoring.

---

# Key Features

## Volunteer Management

- Create Volunteers
- Edit Volunteers
- Delete Volunteers
- View Volunteer Details
- Unique Email Enforcement

---

## Event Management

- Create Events
- Edit Events
- Delete Events
- Event Capacity Management
- Event Status Tracking

---

## Registration Management

- Register Volunteers for Events
- Event and Status Filtering
- Registration Status Tracking
- Duplicate Registration Prevention
- Capacity Validation

Registration statuses include:

- Registered
- Waitlisted
- Cancelled

---

## Attendance Management

- Record Attendance
- Track Volunteer Hours
- Attendance Status Tracking
- Volunteer/Event Selection via Dropdowns

Attendance statuses include:

- Present
- Absent
- Excused

---

## Reporting & Analytics

### Volunteer Hours Leaderboard

Provides:

- Volunteer Rankings
- Total Hours Served
- Events Attended

### Attendance Metrics

Provides:

- Present Counts
- Absent Counts
- Excused Counts
- Total Volunteer Hours

---

## Operational Dashboards

### Executive Dashboard

Displays:

- Total Volunteers
- Data Quality Score
- Missing Email Records
- Duplicate Email Records
- Invalid Phone Records

### Registration Dashboard

Displays:

- Total Registrations
- Registered Count
- Waitlisted Count
- Cancelled Count

### Capacity Monitoring

Identifies:

- Events approaching capacity
- Potential overbooking risks

### Attendance Exceptions

Identifies:

- Present with Zero Hours
- Excessive Hours
- Attendance Without Registration
- Missing Status Values

---

# System Architecture

```text
Volunteer
    │
    ▼
Registration
    ▲
    │
Event
    │
    ▼
Attendance
    │
    ▼
Reporting & Analytics
```

---

# Technology Stack

## Front-End

- Razor Views
- Bootstrap 5
- HTML5
- CSS3

## Back-End

- ASP.NET Core MVC
- C#

## Data Access

- Entity Framework Core
- LINQ

## Database

- SQL Server
- Transact-SQL

## Development Tools

- Visual Studio
- SQL Server Management Studio
- Git
- GitHub

---

# Database Design

Core entities include:

```text
Volunteers

Events

Registrations

Attendance
```

Relationships:

```text
Volunteer → Registrations

Event → Registrations

Volunteer → Attendance

Event → Attendance
```

---

# Data Quality Controls

The application includes multiple database-level and application-level controls.

## Uniqueness

### Volunteer Email

```text
Unique Email Address
```

Enforced through:

```text
Unique Index
```

---

### Registrations

```text
VolunteerId + EventId
```

Enforced through:

```text
Unique Composite Index
```

---

### Attendance

```text
VolunteerId + EventId
```

Enforced through:

```text
Unique Composite Index
```

---

## Referential Integrity

Foreign keys enforce:

```text
Registrations → Volunteers

Registrations → Events

Attendance → Volunteers

Attendance → Events
```

---

## Validation Controls

### Attendance Hours

```text
0 <= HoursServed <= 24
```

### Registration Status

```text
Registered

Waitlisted

Cancelled
```

### Attendance Status

```text
Present

Absent

Excused
```

---

# Documentation

## Architecture

```text
docs/architecture/SystemArchitecture.md
```

Provides:

- Application Architecture
- Database Architecture
- Data Flow
- Operational Design

---

## Deployment

```text
docs/setup/DeploymentGuide.md
```

Provides:

- Installation Steps
- Configuration Instructions
- Validation Procedures

---

## Testing

### Test Cases

```text
docs/testing/TestCases.md
```

Contains 31 functional, integration, and data quality test cases.

### Test Summary

```text
docs/testing/TestSummary.md
```

Contains testing results and validation outcomes.

---

## Runbooks

Located in:

```text
docs/runbooks/
```

Runbooks include:

- Volunteer Registration Failure
- Database Connectivity Failure
- Attendance Reporting Discrepancy
- Data Quality Dashboard Investigation
- Capacity Alert Resolution
- Incident Management Process

---

## Project Retrospective

```text
docs/project/LessonsLearned.md
```

Documents:

- Technical Challenges
- Architectural Decisions
- Data Quality Controls
- Lessons Learned

---

# Screenshots

```text
Screenshots/
```

## Executive Dashboard

Displays organizational and data quality KPIs.

## Volunteer Management

Volunteer administration and maintenance.

## Registration Dashboard

Registration monitoring, filtering, and capacity alerts.

## Attendance Management

Attendance recording and volunteer hours tracking.

## Volunteer Hours Leaderboard

Volunteer participation reporting.

## Data Quality Dashboard

Operational data quality monitoring.

---

# Testing Results

| Area | Tests |
|--------|--------:|
| Volunteers | 4 |
| Events | 3 |
| Registrations | 5 |
| Attendance | 7 |
| Dashboards | 5 |
| Reporting | 3 |
| Data Quality | 4 |
| Total | 31 |

Result:

```text
PASS
```

---

# Application Support Features

This project includes operational support artifacts typically found in enterprise environments:

- Incident Management Process
- Root Cause Analysis Procedures
- Support Runbooks
- Validation Queries
- Dashboard Monitoring
- Data Quality Monitoring

---

# Skills Demonstrated

## Software Development

- ASP.NET Core MVC
- C#
- Entity Framework Core
- SQL Server

## Systems Analysis

- Business Rules Analysis
- Process Modeling
- Database Design
- Requirements Documentation

## Data Quality

- Data Validation
- Constraint Enforcement
- Exception Monitoring
- Data Quality Dashboards

## Application Support

- Incident Management
- Troubleshooting
- Root Cause Analysis
- Operational Monitoring

## Reporting & Analytics

- Dashboard Development
- KPI Reporting
- Volunteer Analytics
- Attendance Analytics

---

# Future Enhancements

Potential future enhancements include:

- Authentication & Authorization
- Role-Based Security
- Audit Logging
- CSV Export
- Excel Export
- Advanced Analytics
- Volunteer Certification Tracking
- Event Waitlists

---

# Author

**Richard Broyles**

BS Information Science  
MS Information Quality

Areas of Interest:

- Systems Analysis
- Application Support
- Data Governance
- Data Quality Management
- Software Development

---

# Portfolio Disclaimer

This application was created as a portfolio project to demonstrate software development, systems analysis, application support, and information quality management skills.

All data, documentation, test cases, runbooks, and reports are fictional and do not contain confidential or proprietary information.
