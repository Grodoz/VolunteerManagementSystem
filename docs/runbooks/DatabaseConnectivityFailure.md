# Database Connectivity Failure Runbook

## Document Information

| Item | Value |
|--------|--------|
| Runbook ID | RB-002 |
| Runbook Name | Database Connectivity Failure |
| Application | Volunteer Management System |
| Module | Infrastructure |
| Severity | High |
| Owner | Application Support |
| Last Updated | November 2026 |

---

# Purpose

This runbook provides support personnel with procedures for investigating and resolving database connectivity failures within the Volunteer Management System.

---

# Overview

The Volunteer Management System relies on SQL Server and Entity Framework Core for data access. Any disruption to database connectivity may impact:

- Volunteer Management
- Event Management
- Registrations
- Attendance Tracking
- Reporting
- Dashboards

---

# Symptoms

Users may report:

- Application pages fail to load
- Error message displayed when saving records
- Dashboard metrics missing
- Reports fail to generate
- Registration process fails
- Attendance process fails

Common error messages:

```text
Cannot open database requested by the login.

Login failed for user.

A network-related or instance-specific error occurred.

Database operation failed.

Unable to connect to SQL Server.
```

---

# Business Impact

### High Impact

The following functions become unavailable:

```text
Volunteer Creation

Event Creation

Registration Processing

Attendance Recording

Reporting
```

### Risk

```text
Data entry halted

Reporting unavailable

Operational visibility reduced
```

---

# Initial Triage

## Step 1: Confirm Scope

Determine:

- Single user affected?
- Multiple users affected?
- Entire application affected?

Document findings.

---

## Step 2: Verify Application Availability

Browse:

```text
Home

Volunteers

Events

Registrations

Attendance
```

### Observation

| Result | Interpretation |
|----------|----------|
| All pages fail | Possible database outage |
| One page fails | Possible module issue |
| Dashboard fails | Database query issue |

---

## Step 3: Capture Error Message

Document:

```text
Date/Time

Page

User

Full Error Message
```

Screenshot if possible.

---

# Investigation Scenarios

---

## Scenario 1: Incorrect Connection String

### Symptoms

Application starts but database operations fail.

Example:

```text
Cannot open database requested by the login.
```

### Verification

Open:

```text
appsettings.json
```

Locate:

```json
ConnectionStrings
```

Verify:

- Server Name
- Database Name
- Authentication settings

### Resolution

Update connection string and restart application.

---

## Scenario 2: Database Does Not Exist

### Verification

Connect using SQL Server Management Studio.

Run:

```sql
SELECT name
FROM sys.databases
ORDER BY name;
```

### Expected Result

```text
VolunteerManagement
```

exists.

### Resolution

Create database or restore from backup.

---

## Scenario 3: Login Failure

### Symptoms

```text
Login failed for user.
```

### Verification

Run:

```sql
SELECT SUSER_SNAME();
```

Verify user has access.

### Resolution

Grant database permissions.

Example:

```sql
CREATE USER [DOMAIN\User]
FOR LOGIN [DOMAIN\User];

ALTER ROLE db_owner
ADD MEMBER [DOMAIN\User];
```

---

## Scenario 4: LocalDB Instance Not Available

### Symptoms

Startup failure.

Database unavailable.

### Verification

Open Command Prompt:

```cmd
sqllocaldb info
```

Verify expected instance exists.

Example:

```text
MSSQLLocalDB
```

### Resolution

Start LocalDB:

```cmd
sqllocaldb start MSSQLLocalDB
```

---

## Scenario 5: SQL Server Service Stopped

### Verification

Open:

```text
SQL Server Configuration Manager
```

Confirm:

```text
SQL Server Service = Running
```

### Resolution

Start service.

Retest application.

---

## Scenario 6: Entity Framework Model Failure

### Symptoms

Application starts but model creation fails.

Example:

```text
Entity type requires a primary key.
```

### Verification

Review:

```text
Models

DbContext
```

Confirm:

```text
Primary Keys

Foreign Keys

Navigation Properties
```

exist.

### Resolution

Correct EF model configuration.

Rebuild application.

---

# Verification Steps

After corrective action:

## Test Volunteer Query

Navigate:

```text
Volunteers
```

Expected:

```text
Volunteer list loads successfully.
```

---

## Test Event Query

Navigate:

```text
Events
```

Expected:

```text
Event list loads successfully.
```

---

## Test Registration Creation

Expected:

```text
Registration created successfully.
```

---

## Test Attendance Creation

Expected:

```text
Attendance record created successfully.
```

---

## Test Dashboard

Verify:

```text
Volunteer Counts

Event Counts

Registration Metrics

Attendance Metrics
```

load correctly.

---

# Escalation Criteria

Escalate immediately if:

- Database unavailable for more than 15 minutes
- SQL Server service will not start
- Database corruption suspected
- Repeated login failures occur
- Multiple users impacted

Escalation Group:

```text
Tier 2 Application Support
```

or

```text
Database Administrator
```

---

# Monitoring Metrics

Track:

- Database Availability %
- Connection Failure Count
- Mean Time To Resolution (MTTR)
- Login Failure Count
- Number of Database Incidents

---

# Root Cause Documentation

Document:

## Incident Number

```text
INC-XXXX
```

## Root Cause

```text
Connection String

Login Failure

Database Offline

Service Failure

Configuration Error
```

## Resolution

Describe corrective action taken.

## Prevention

Describe steps taken to prevent recurrence.

---

# Related Runbooks

- Volunteer Registration Failure
- Attendance Reporting Issue
- Data Quality Dashboard Investigation
- Capacity Alert Resolution

---

# Success Criteria

Database connectivity is restored when:

- Application loads successfully
- CRUD operations function normally
- Dashboards load data
- Reports execute successfully
- No database-related errors remain
