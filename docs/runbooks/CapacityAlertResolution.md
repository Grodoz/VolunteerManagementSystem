# Capacity Alert Resolution Runbook

## Document Information

| Item | Value |
|--------|--------|
| Runbook ID | RB-005 |
| Runbook Name | Capacity Alert Resolution |
| Application | Volunteer Management System |
| Module | Events & Registrations |
| Severity | Medium |
| Owner | Application Support |
| Last Updated | November 2026 |

---

# Purpose

This runbook provides procedures for investigating and resolving event capacity alerts identified within the Volunteer Management System.

Capacity alerts indicate that an event has reached or exceeded the configured capacity threshold and may require operational intervention.

---

# Overview

The Capacity Alert Dashboard identifies events approaching maximum registration capacity.

Current business rule:

```text
Alert Threshold = 80% Capacity
```

Example:

```text
Event Capacity = 50

Registrations = 40

Capacity Utilization = 80%

Alert Generated
```

---

# Symptoms

Users may report:

- Event appears on Capacity Alert dashboard
- Unable to register additional volunteers
- Registration capacity warnings displayed
- Event appears oversubscribed

---

# Business Impact

### Operational Impact

- Available seats may be limited
- New registrations may be blocked
- Waitlist process may be required

### Reporting Impact

- Registration metrics affected
- Capacity dashboards updated

---

# Initial Triage

## Step 1: Gather Information

Document:

- Event Name
- Event ID
- Capacity
- Current Registration Count
- Date Alert Generated

---

## Step 2: Verify Alert

Navigate to:

```text
Registrations Dashboard
```

Review:

```text
Capacity Alert Card
```

Confirm event appears in alert list.

---

# Investigation Procedure

## Step 1: Verify Event Capacity

Run:

```sql
SELECT
    EventId,
    EventName,
    Capacity
FROM Events
WHERE EventId = @EventId;
```

### Expected Result

Event exists and capacity value is valid.

---

## Step 2: Verify Registration Count

Run:

```sql
SELECT
    COUNT(*) AS RegistrationCount
FROM Registrations
WHERE EventId = @EventId
AND RegistrationStatus = 'Registered';
```

Document result.

---

## Step 3: Calculate Utilization

Formula:
```text
Utilazation % = Registered Seats ÷ Capacity × 100
```

Example:

```text
40 ÷ 50 × 100 = 80%
```

---

## Step 4: Confirm Dashboard Accuracy
Run:

```sql
SELECT
    e.EventName,
    e.Capacity,
    COUNT (r.RegistrationId) AS RegistrationCount
FROM Events e
LEFT JOIN Registrations r
    ON e.EventId = r.EventId
GROUP BY
    e.EventName,
   e.Capacity;
```

### Expected Result
Dashboard values match database values.

---

# Resolution Scenarios
---

## Scenario 1 Capacity Alert is Valid

### Conditions
```text
Registration Count ≥ 80%  Capacity
```

### Resolution

No corrective action required.

Continue monitoring.

### Optional Actions
- Notify event coordinator
- Monitor registration volume- Prepare waitlist process

---

## Scenario 2: Capacity Increase Approved
### Conditions

Additional volunteers can be accommodated.

### Resolution
Update capacity value.

Example:
```sql
UPDATE Events
SET Capacity * 75 
WHERE EventId = @EventId;
```

Verify dashboard updates correctly.

---

## Scenario 3: Additional Event Required

### Conditions

Capacity cannot be increased.

### Resolution

Create a second event.

Example:

```text
Community Food Drive

Session A

Session B
```

Redistribute registrations.

---

## Scenario 4: Event Overbooked

### Conditions

```text
Registrations > Capacity
```

### Verification

Run:

```sql
SELECT
    e.EventName,
    e.Capacity,
    COUNT(r.RegistrationId) AS Registrations
FROM Events e
INNER JOIN Registrations r
    ON e.EventId = r.EventId
WHERE e.EventId = @EventId
GROUP BY
    e.EventName,
    e.Capacity
HAVING COUNT(r.RegistrationId) > e.Capacity;
```

### Resolution

Choose one

```text
Increase Capacity
Cancel Registrations

Move Registrations

Create waitlist
```

---

## Scenario 5: False Capacity Alert

### Symptoms
Dashboard indicates alert but registration counts appear incorrect.

### Verification

Compare:

```text
Dashboard Count
```

against:

```sql
SELECT
    COUNT(*)
FROM Registrations
WHERE EventId = @EventId;
```

### Resolution

Investigate:

- Dashboard calculation logic
- Data synchronization issues
- Duplicate registrations

Escalate if required.

---

# Data Quality Validation
## Duplicate Registrations

Run

```sql
SELECT
    VolunteerId,
   EventId,
    COUNT(*) AS DuplicateCount FROM Registrations
GROUP BY
    VolunteerId,
    EventId
HAVING COUNT(*) > 1;
```

### Expected Result

No duplicate rows.

---

## Invalid Capacity Values
Run:

```sql
SELECT *
FROM Events WHERE Capacity <= 0;
```

### Expected Result

No rows returned.

---
# Post Resolution Validation

After corrective action:

1. Refresh Registration Dashboard
2. Verify Capacity Alert Card
3. Verify Registration Totals
4. Verify Event Details Page

### Expected Result
```text
Capacity calculations accurate.

Alerts reflect current event state.

Dashboard metrics updated correctly.
```

---

# Escalation Criteria

Escalate if:

- Event becomes significantly overbooked
- Dashboard calculations appear incorrect
- Capacity information is missing- Multiple events affected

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

- Events Near Capacity
- Events at Capacity
- Overbooked Events
- Capacity Increases Approved - Registration Due to Capacity

---

# Root Cause Categories

Document root cause

```text
High Registration Volume
Incorrect Capacity Configuration
Duplicate Registrations

Dashboard Logic Error

Operational Planning Issue
```

---

# Related Runbooks

- Volunteer Registration Failure
- Database Connectivity Failure
- Attendance Reporting Discrepancy
- Data Quality Dashboard Investigation

---

# Success Criteria
The incident is considered resolved when:

- Dashboard metrics match database values
- Capacity calculations are accurate
- Registration processing functions normally
- Event capacity reflects operational requ*rements

Result:

```text
Capacity Alert Successfully Resolved
```
