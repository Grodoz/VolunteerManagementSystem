# Attendance Reporting Discrepancy Runbook

## Document Information

| Item | Value |
|--------|--------|
| Runbook ID | RB-003 |
| Runbook Name | Attendance Reporting Discrepancy |
| Application | Volunteer Management System |
| Module | Attendance & Reporting |
| Severity | Medium |
| Owner | Application Support |
| Last Updated | November 2026 |

---

# Purpose

This runbook provides procedures for investigating and resolving discrepancies in attendance reporting, volunteer hours calculations, attendance dashboards, and leaderboard metrics.

---

# Overview

Attendance reports are used to support:

- Volunteer participation tracking
- Volunteer hours reporting
- Attendance dashboards
- Operational metrics
- Management reporting

Any discrepancy may impact reporting accuracy and business decision-making.

---

# Symptoms

Users may report:

- Volunteer hours appear incorrect
- Attendance totals do not match expectations
- Leaderboard rankings are wrong
- Attendance dashboard shows inaccurate values
- Attendance records missing from reports
- Total volunteer hours differ from manual calculations

---

# Business Impact

### Operational Impact

- Management reports become unreliable
- Volunteer recognition may be affected
- Participation metrics may be inaccurate

### User Impact

- Loss of confidence in reporting
- Additional time spent validating data

---

# Initial Triage

## Step 1: Gather Information

Document:

- Report Name
- Volunteer Name (if applicable)
- Event Name (if applicable)
- Date Identified
- Expected Value
- Actual Value

---

## Step 2: Verify Scope

Determine whether the issue affects:

```text
Single Volunteer

Single Event

Multiple Events

Entire Report
```

---

## Step 3: Capture Evidence

Obtain:

- Screenshot of report
- Screenshot of attendance records
- SQL query results if available

---

# Investigation Scenarios

---

## Scenario 1: Volunteer Hours Incorrect

### Symptoms

Volunteer leaderboard displays incorrect hours.

### Verification

Run:

```sql
SELECT
    v.FirstName,
    v.LastName,
    SUM(a.HoursServed) AS TotalHours
FROM Attendance a
INNER JOIN Volunteers v
    ON a.VolunteerId = v.VolunteerId
GROUP BY
    v.FirstName,
    v.LastName
ORDER BY
    TotalHours DESC;
```

### Expected Result

Totals should match leaderboard values.

### Resolution

Correct attendance records containing inaccurate hours.

---

## Scenario 2: Missing Attendance Records

### Symptoms

Volunteer attendance not appearing in reports.

### Verification

Run:

```sql
SELECT *
FROM Attendance
WHERE VolunteerId = @VolunteerId;
```

### Expected Result

Attendance records exist.

### Resolution

Create missing attendance record or correct invalid data.

---

## Scenario 3: Attendance Without Registration

### Symptoms

Attendance totals exceed registration counts.

### Verification

Run:

```sql
SELECT
    a.AttendanceId,
    a.VolunteerId,
    a.EventId
FROM Attendance a
LEFT JOIN Registrations r
    ON a.VolunteerId = r.VolunteerId
    AND a.EventId = r.EventId
WHERE r.RegistrationId IS NULL;
```

### Expected Result

No rows returned.

### Resolution

Create missing registration or remove invalid attendance.

---

## Scenario 4: Duplicate Attendance Records

### Symptoms

Volunteer hours appear inflated.

### Verification

Run:

```sql
SELECT
    VolunteerId,
    EventId,
    COUNT(*) AS Recordcount
FROM Attendance
GROUP BY
    VolunteerId,
    EventId
HAVING COUNT(*) > 1;
```

### Expected Result

No rows returned.

### Resolution

Remove duplicate attendance records.

---

## Scenario 5: Excessive Hours Recorded

### Symptoms

Volunteer hours appear unusually high.

### Verification

Run:

```sql
SELECT *
FROM Attendance
WHERE HoursServed > 12;
```

### Expected Result

No unexpected values.

### Resolution

Review source records and correct data entry errors.

---

## Scenario 6: Present with Zero Hours

### Symptoms

Attendance dashboard exception count increases.

### Verification

Run:

```sql
SELECT *
FROM Attendance
WHERE AttendanceStatus = 'Present'
AND HoursServed = 0;
```

### Resolution

Confirm attendance was recorded correctly and update hours if necessary.

---

# Dashboard Validation

## Attendance Metrics

Verify:

```text
Present Count

Absent Count

Excused Count

Total Attendance Records

Total Volunteer Hours
```

### Validation Query

```sql
SELECT
    AttendanceStatus,
    COUNT(*) AS TotalRecords
FROM Attendance
GROUP BY Attendance*tatus;
```

### Expected Result

Dashboard counts match query results.

---

# Volunteer Hours Leaderboard Validation

## Verification Query

```sql
SELECT
   v.FirstName,
    v.LastName,
   SUM(a.HoursServed) AS TotalHours
    COUNT(*) AS EventsAttended
FROM Attendance a
INNER JOIN Volunteers v
    ON a.VolunteerId = v.VolunteerId
GROUP BY
    v.FirstName,
    v.LastName
ORDER BY
    TotalHours DESC;
```

### Expected Result

Leaderboard matches query results exactly.

---

# Data Quality Validation

Review for:

### Missing Attendance Status

```sql
SELECT *
FROM Attendance
WHERE AttendanceStatus IS NULL;
```

### Invalid Hours

```sql
SELECT *
FROM Attendance
WHERE HoursServed < 0
OR HoursServed > 24;
```

### Attendance Without Registration

```sql
SELECT *
FROM Attendance a
WHERE NOT EXISTS
(
    SELECT 1
    FROM Registrations r
    WHERE r.VolunteerId = a.VolunteerId
    AND r.EventId = a.EventId
);
```

---

# Resolution Verification

After corrective action:

1. Refresh Attendance page
2. Refresh Registration Dashboard
3. Refresh Volunteer Hours Leaderboard
4. Re-run validation queries

### Expected Result

```text
Report totals match underlying data.

Dashboard metrics accurate.

Exceptions resolved.
```

---

# Escalation Criteria

Escalate if:

- Reporting discrepancy affects multiple modules
- Dashboard calculations fail repeatedly
- Large numbers of attendance records affected
- Database corruption suspected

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

- Attendance Reporting Incidents
- Hours Calculation Errors
- Attendance Exceptions
- Mean Time To Resolution (MTTR)
- Reporting Accuracy Issues

---

# Root Cause Categories

Document identified root cause:

```text
Data Entry Error

Missing Attendance Record

Missing Registration

Calculation Error

Reporting Defect

Database Constraint Failure
```

---

# Related Runbooks

- Volunteer Registration Failure
- Database Connectivity Failure
- Data Quality Dashboard Investigation
- Capacity Alert Resolution

---

# Success Criteria

Attendance reporting is considered restored when:

- Dashboard values match database records
- Volunteer hours calculations are accurate
- Attendance exception counts are correct
- Leaderboard rankings are accurate
- No unresolved reporting discrepancies remain
