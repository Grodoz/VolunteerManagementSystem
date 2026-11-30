# Data Quality Dashboard Investigation Runbook

## Document Information

| Item | Value |
|--------|--------|
| Runbook ID | RB-004 |
| Runbook Name | Data Quality Dashboard Investigation |
| Application | Volunteer Management System |
| Module | Data Quality Dashboard |
| Severity | Medium |
| Owner | Application Support |
| Last Updated | November 2026 |

---

# Purpose

This runbook provides procedures for investigating anomalies, unexpected metrics, and discrepancies identified within the Data Quality Dashboard.

The dashboard is designed to identify data quality issues affecting volunteer management operations and reporting accuracy.

---

# Overview

The Data Quality Dashboard monitors:

- Duplicate Email Addresses
- Missing Email Addresses
- Invalid Phone Numbers
- Attendance Exceptions
- Duplicate Registrations
- Capacity Alerts
- Overall Data Quality Metrics

---

# Symptoms

Users may report:

- Unexpected increase in dashboard exception counts
- Data quality score drops unexpectedly
- Duplicate records appearing
- Missing volunteer contact information
- Dashboard values inconsistent with underlying data
- Attendance exception count appears incorrect

---

# Business Impact

### Operational Impact

- Reduced reporting accuracy
- Decreased confidence in volunteer data
- Increased manual data correction effort

### Data Quality Impact

- Inaccurate volunteer communications
- Registration processing issues
- Reporting discrepancies

---

# Initial Triage

## Step 1: Gather Information

Document:

- Dashboard metric impacted
- Date/Time issue identified
- Reported value
- Expected value
- Screenshot of dashboard

---

## Step 2: Verify Scope

Determine:

```text
Single Record

Single Dashboard Metric

Multiple Dashboard Metrics

Entire Dashboard
```

---

## Step 3: Reproduce Issue

Open:

```text
Data Quality Dashboard
```

Verify issue is reproducible.

Document findings.

---

# Investigation Procedures

---

## Scenario 1: Duplicate Email Addresses

### Symptoms

Duplicate Email count increases.

### Verification

Run:

```sql
SELECT
    EmailAddress,
    COUNT(*) AS DuplicateCount
FROM Volunteer
GROUP BY EmailAddress
HAVING COUNT(*) > 1;
```

### Expected Result

No duplicate rows returned.

### Resolution

Review duplicate records.

Determine:

```text
Merge Records

Delete Duplicate

Correct Email Address
```

---

## Scenario 2: Missing Email Addresses

### Symptoms

Missing Email count increases.

### Verification

Run:

```sql
SELECT *
FROM Volunteers
WHERE EmailAddress IS NULL
OR EmailAddress = '';
```

### Resolution

Update volunteer records with valid email addresses.

---

## Scenario 3: Invalid Phone Numbers

### Symptoms

Invalid phone count increases.

### Verification

Run:

```sql
SELECT *
FROM Volunteers
WHERE LEN(ISNULL(PhoneNumber,'')) < 10;
```

### Resolution

Correct phone number formatting.

Update volunteer records.

---

## Scenario 4: Duplicate Registrations

### Symptoms

Registration anomalies detected.

### Verification

Run:

```sql
SELECT
    VolunteerId,
    EventId,
    COUNT(*) AS RegistrationCount
FROM Registrations
GROUP BY
    VolunteerId,
   EventId
HAVING COUNT(*) > 1;
```

### Expected Result

No records returned.

### Resolution

Remove duplicate registration records.

Verify unique index remains active.

---

## Scenario 5: Attendance Without Registration

### Symptoms

Attendance exception count increases.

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

### Resolution

Determine whether:

```text
Registration Missing

Attendance Entered Incorrectly
```

Correct affected records.

---

## Scenario 6: Present with Zero Hours

### Symptoms

Attendance exception present.

### Verification

Run:

```sql
SELECT *
FROM Attendance
WHERE AttendanceStatus = 'Present'
AND HoursServed = 0;
```

### Resolution

Validate attendance information with event coordinator.

Update hours worked as necessary.

---

## Scenario 7: Excessive Hours Recorded

### Symptoms

Hours exception detected.

### Verification

Run:

```sql
SELECT *
FROM Attendance
WHERE HoursServed > 12;
```

### Resolution

Investigate potential data entry error.

Correct attendance values.

---

## Scenario 8: Capacity Alert Investigation

### Symptoms

Event appears on Capacity Alert dashboard.

### Verification

Run:

```sql
SELECT
    e.EventName,
    e.Capacity,
    COUNT(r.RegistrationId) AS RegistrationCount
FROM Events e
LEFT JOIN Registrations r
    ON r.EventId = e.EventId
GROUP BY
    e.EventName,
    e.Capacity;
```

### Resolution

Determine if event requires:

```text
Capacity Increase

Additional Event

Waitlist Process
```

---

# Dashboard Metric Validation

## Volunteer Metrics

Verify:

```sql
SELECT COUNT(*)
FROM Volunteers;
```

Matches dashboard count.

---

## Event Metrics

Verify:

```sql
SELECT COUNT(*)
FROM Events;
```

Matches dashboard count.

---

## Registration Metrics

Verify:

```sql
SELECT
    RegistrationStatus,
    COUNT(*)
FROM Registrations
GROUP BY RegistrationStatus;
```

Matches dashboard values.

---

## Attendance Metrics

Verify:

```sql
SELECT
    AttendanceStatus,
    COUNT(*)
FROM Attendance
GROUP BY AttendanceStatus;
```

Matches dashboard values.

---

# Root Cause Categories

Document identified root cause.

### Data Entry Error

Examples:

```text
Incorrect Hours

Missing Email

Invalid Phone Number
```

---

### Process Failure

Examples:

```text
Attendance Without Registration

Missing Registration
```

---

### Application Defect

Examples:

```text
Incorrect Dashboard Calculation

Incorrect Report Logic
```

---

### Constraint Failure

Examples:

```text
Unique Index Missing

Foreign Key Missing

Check Constraint Missing
```

---

# Escalation Criteria
Escalate if:

- Multiple dashboard metrics impacted
- Dashboard fails to load
- Repeated discrepancies occur
- Calculation logic appears incorrect
- Large-scale data issues identified

Escalation Group:

```text
Tier 2 Application Support
```

or

```text
Development Team
```

---

# Monitoring Metrics

Track:

- Duplicate Email Count
- Missing Email Count
- Invalid Phone Count
- Attendance Exception Count
- Duplicate Registration Attempts
- Capacity Alert Count

Trend analysis should be reviewed periodically.

---
## Resolution Verification

After corrective action:

1. Refresh dashboard
2. Re-run verification queries
3. Compare dashboard metrics
4. Verify counts match source data

### Expected Result

```text
Dashboard metrics accurately reflect database records.

Exceptions are resolved.
No unexplained discrepancies remain.
```

---

# Related Runbooks

- Volunteer Registration Failure
- Database Connectivity Failure
- Attendance Reporting Discrepancy
- Capacity Alert Resolution

---

# Success Criteria

The Data Quality Dashboard investigation is complete when:

- Root cause identified
- Data corrected
- Dashboard metrics validated
- Exceptions resolved
- Documeneation completed

Result:

```text
Data Quality Dashboard Operating Normally
```
