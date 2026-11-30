# Volunteer Management System
# Test Cases

## Overview

This document contains functional, integration, data quality, and reporting test cases for the Volunteer Management System.

---

# Volunteer Management

## TC-001 Create Volunteer

| Field | Value |
|---------|---------|
| Test Case ID | TC-001 |
| Module | Volunteers |
| Objective | Verify a volunteer can be created successfully |
| Priority | High |

### Preconditions

- Application is running
- User is on Volunteers screen

### Test Steps

1. Click Create Volunteer
2. Enter valid volunteer information
3. Click Save

### Expected Results

- Volunteer record is created
- Volunteer appears in Volunteer list

---

## TC-002 Edit Volunteer

| Field | Value |
|---------|---------|
| Test Case ID | TC-002 |
| Module | Volunteers |
| Objective | Verify volunteer information can be updated |
| Priority | High |

### Test Steps

1. Open existing volunteer
2. Click Edit
3. Change phone number
4. Click Save

### Expected Results

- Updated information is saved
- Changes appear in Volunteer list

---

## TC-003 Delete Volunteer

| Field | Value |
|---------|---------|
| Test Case ID | TC-003 |
| Module | Volunteers |
| Objective | Verify volunteer can be deleted |
| Priority | Medium |

### Test Steps

1. Select volunteer
2. Click Delete
3. Confirm deletion

### Expected Results

- Volunteer is removed
- Record no longer appears in Volunteers list

---

## TC-004 Duplicate Email Validation

| Field | Value |
|---------|---------|
| Test Case ID | TC-004 |
| Module | Volunteers |
| Objective | Verify duplicate emails are rejected |
| Priority | High |

### Test Steps

1. Create volunteer using an email already assigned to another volunteer
2. Click Save

### Expected Results

- Validation error displayed
- Record not saved

---

# Event Management

## TC-005 Create Event

### Test Steps

1. Navigate to Events
2. Click Create Event
3. Enter valid event information
4. Save

### Expected Results

- Event is created
- Event appears in Event list

---

## TC-006 Capacity Validation

### Test Steps

1. Create event
2. Enter Capacity = 0
3. Save

### Expected Results

- Validation error displayed
- Event not created

---

## TC-007 Edit Event

### Test Steps

1. Open existing event
2. Modify location
3. Save

### Expected Results

- Changes saved successfully

---

# Registration Management

## TC-008 Create Registration

### Test Steps

1. Navigate to Registrations
2. Click Create Registration
3. Select volunteer
4. Select event
5. Save

### Expected Results

- Registration created successfully
- Registration appears in Registration list

---

## TC-009 Duplicate Registration Prevention

### Test Steps

1. Create registration
2. Attempt identical registration

### Expected Results

- Registration rejected
- User receives validation message

---

## TC-010 Capacity Enforcement

### Test Steps

1. Fill event to capacity
2. Attempt additional registration

### Expected Results

- Registration blocked
- Capacity warning displayed

---

## TC-011 Registration Filter by Event

### Test Steps

1. Select Event filter
2. Choose event

### Expected Results

- Only registrations for selected event displayed

---

## TC-012 Registration Filter by Status

### Test Steps

1. Select Status filter
2. Choose Registered

### Expected Results

- Only Registered records displayed

---

# Attendance Management

## TC-013 Record Attendance

### Test Steps

1. Navigate to Attendance
2. Click Record Attendance
3. Select volunteer
4. Select event
5. Enter hours
6. Save

### Expected Results

- Attendance record created

---

## TC-014 Attendance Status Validation

### Test Values

```text
Present
Absent
Excused
```

### Expected Results

- Record saved successfully

---

## TC-015 Invalid Attendance Status

### Test Value

```text
Unknown
```

### Expected Results

- Database constraint violation
- Record not saved

---

## TC-016 Hours Served Validation

### Test Value

```text
4.5
```

### Expected Results

- Record saved

---

## TC-017 Negative Hours Validation

### Test Value

```text
-1
```

### Expected Results

- Validation error
- Record not saved

---

## TC-018 Excessive Hours Validation

### Test Value

```text
25
```

### Expected Results

- Validation error
- Record not saved

---

## TC-019 Duplicate Attendance Prevention

### Test Steps

1. Create attendance record
2. Attempt duplicate attendance

### Expected Results

- Duplicate attendance rejected

---

# Dashboard & Monitoring

## TC-020 Registration Summary Cards

### Test Steps

1. Open Registrations page

### Expected Results

- Totals match database values

---

## TC-021 Capacity Alert Detection

### Test Steps

1. Register volunteers until event reaches 80% capacity

### Expected Results

- Event appears in Capacity Alert card

---

## TC-022 Attendance Exceptions Detection

### Test Steps

1. Create attendance with Present status and 0 hours

### Expected Results

- Exception appears in dashboard

---

## TC-023 Attendance Without Registration

### Test Steps

1. Insert attendance record without registration

### Expected Results

- Exception appears in dashboard

---

## TC-024 Excessive Hours Detection

### Test Steps

1. Record attendance greater than 12 hours

### Expected Results

- Exception appears in dashboard

---

# Reporting

## TC-025 Volunteer Hours Leaderboard

### Test Steps

1. Open Volunteer Hours Leaderboard

### Expected Results

- Volunteers displayed in descending order of total hours

---

## TC-026 Total Hours Calculation

### Test Steps

1. Sum attendance hours manually

### Expected Results

- Leaderboard total matches manual calculation

---

## TC-027 Average Hours Calculation

### Test Steps

1. Calculate average volunteer hours manually

### Expected Results

- Dashboard average is correct

---

# Data Quality Controls

## TC-028 Unique Volunteer Email Constraint

### Test Steps

1. Create volunteer with duplicate email

### Expected Results

- SQL constraint prevents insertion

---

## TC-029 Registration Referential Integrity

### Test Steps

1. Attempt registration with non-existent VolunteerId

### Expected Results

- Foreign key violation

---

## TC-030 Attendance Referential Integrity

### Test Steps

1. Attempt attendance with non-existent EventId

### Expected Results

- Foreign key violation

---

## TC-031 Attendance Unique Constraint

### Test Steps

1. Create duplicate attendance for same volunteer and event

### Expected Results

- Unique index violation
- Record not saved

---

# Test Summary

| Area | Number of Test Cases |
|--------|--------|
| Volunteers | 4 |
| Events | 3 |
| Registrations | 5 |
| Attendance | 7 |
| Dashboards | 5 |
| Reporting | 3 |
| Data Quality | 4 |
| Total | 31 |

---

# Success Criteria

The application passes testing when:

- All CRUD operations succeed
- Business rules are enforced
- Data quality constraints function correctly
- Dashboard metrics match underlying data
- Reports produce accurate calculations
- Foreign key constraints prevent invalid records
- Unique indexes prevent duplicate records
