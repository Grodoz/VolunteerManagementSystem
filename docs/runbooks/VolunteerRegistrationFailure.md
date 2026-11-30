# Volunteer Registration Failure Runbook

## Document Information

| Item | Value |
|--------|--------|
| Runbook ID | RB-001 |
| Runbook Name | Volunteer Registration Failure |
| Application | Volunteer Management System |
| Module | Registrations |
| Severity | Medium |
| Owner | Application Support |
| Last Updated | November 2026 |

---

# Purpose

This runbook provides support personnel with procedures for investigating and resolving volunteer registration failures within the Volunteer Management System.

---

# Symptoms

Users may report one or more of the following:

- Unable to register a volunteer for an event
- Error message displayed during registration
- Registration not appearing in registration list
- Registration saved incorrectly
- Registration process hangs or times out

---

# Impact

### Business Impact

- Volunteer cannot participate in event
- Event participation metrics may be inaccurate
- Event capacity calculations may be affected

### User Impact

- Registration process interrupted
- Reduced confidence in application

---

# Initial Triage

## Step 1: Gather Information

Document:

- Volunteer Name
- Event Name
- Date/Time of Failure
- Error Message
- Steps performed by user

---

## Step 2: Verify Application Availability

Navigate to:

```text
Home
Volunteers
Events
Registrations
```

Verify all pages load successfully.

### Expected Result

```text
Application responds normally.
```

---

## Step 3: Verify Database Connectivity

Attempt:

```text
Create Volunteer

OR

Create Event
```

### Expected Result

```text
Record saves successfully.
```

If save operations fail:

Escalate to:

```text
Database Connectivity Investigation
```

---

# Investigation Scenarios

---

## Scenario 1: Duplicate Registration

### Symptoms

User receives:

```text
Volunteer is already registered for this event.
```

### Verification

Run:

```sql
SELECT *
FROM Registrations
WHERE VolunteerId = @VolunteerId
AND EventId = @EventId;
```

### Expected Result

Existing registration found.

### Resolution

Inform user that registration already exists.

---

## Scenario 2: Event Capacity Reached

### Symptoms

User receives:

```text
Event capacity has been reached.
```

### Verification

Run:

```sql
SELECT
    EventId,
    Capacity
FROM Events
WHERE EventId = @EventId;
```

Count registrations:

```sql
SELECT COUNT(*)
FROM Registrations
WHERE EventId = @EventId;
```

### Resolution
Options:

- Increase event capacity - Create waitlist process - Direct user to another event

--

## Scenario 3: Invalid Volunteer

### Symptoms

Volunteer cannot be selected.

## Verification

Run:

```sql
SELECT
FROM Volunteers
WHERE VolunteerId = @VolunteerId;
```

### Resolution
Create volunteer record if missing.

---

## Scenario 4: Invalid Event

# Symptoms

Event missing from registration dropdown.

### Verification

Run:

```sql
SELECT *
FROM Events
WHERE EventId = @EventId;
```

### Resolution

Create event if missing.

---

## Scenario 5: Database Constraint Violation

### Symptoms
Application error occurs during save.

### Verification
Review SQL Server error log or application exception details.

Co*mon causes:

- Duplicate registration
- Foreign key violation
- Invalid status value

### Resolution

Correct data and retry registration.

---

# Validation Steps

After corrective action:

1. Attempt registration again.
2. Open Registrations page.
3. Verify volunteer appears in registration list.
4. Verify event capacity calculations update.

### Successful Outcome
```text
Registration created successfully.
Volunteer appears on registration dashboard.
```

---

## Escalation Criteria

Escalate if:

- Database unavailable
- Multiple users affected
- Application unavailable - Repeated registration failures after validation

Escalation Group:

```text
Application Support Tier 2
```

---

# Related Runbooks

- Database Connectivity Failure
- Capacity Alert Resolution
- Attendance Reporting Issue
- Data Quality Investigation

---

# Metrics
Track:

- Registration Failure Count
- Duplicate Registration Attempts - Capacity Limit Rejections - Average Resolution Time

These metrics support ongoing operational monitoring and process improvements
