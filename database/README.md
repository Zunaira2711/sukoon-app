# database/ · Firestore design

Sukoon uses **Cloud Firestore** (a NoSQL document database). Data lives in
**collections** of **documents**; each document has fields. There are no SQL
tables or joins, so related data is linked by IDs (for example `patientId`).

Security rules that enforce the "Who can read / write" column are in
[`../backend/firestore.rules`](../backend/firestore.rules).

## Collections

### Accounts and roles

| Collection / document ID | Fields | Who can read / write |
|---|---|---|
| `users/{uid}` | name, email, role (`patient` \| `doctor` \| `admin`), createdAt | The user; admin reads all; linked doctor reads their patients. Role cannot be changed by the user |
| `consents/{uid}` | acceptedAt, withdrawnAt?, aiGuideOptIn | The patient only |
| `doctors/{uid}` | name, pmdcNumber, speciality, status (`pending` \| `verified` \| `rejected`), rejectionReason?, licenceUrl?, submittedAt, patientCount | Anyone signed in reads; the doctor creates (as pending); only admin changes status |

### Linking a patient to a doctor

| Collection / document ID | Fields | Who can read / write |
|---|---|---|
| `inviteCodes/{code}` | doctorId, status (`active` \| `used` \| `expired`), expiresAt, usedBy? | Verified doctor creates; patient marks it used when redeeming |
| `links/{patientId}` | doctorId, status (`active` \| `ended`), linkedAt, code | Patient, linked doctor, admin read; created in transaction 1; only admin ends a link |

One document per patient (ID = patient's uid), so a patient can only ever have one doctor.

### Daily tracking

| Collection / document ID | Fields | Who can read / write |
|---|---|---|
| `checkins/{patientId}_{yyyy-MM-dd}` | patientId, date, mood (1–5), anxiety (1–5), sleepHours, note?, createdAt | Patient writes; linked doctor reads. The ID makes "one per day" automatic |
| `streaks/{patientId}` | current, lastCheckInDate | Updated with the check-in in transaction 2 |
| `questionnaires/{id}` | patientId, type (`phq9` \| `gad7`), answers[], total, completedAt | Patient writes; linked doctor reads |
| `questionnaireSchedules/{patientId}` | phq9Weekly, gad7Weekly, dueWeekday | Linked doctor writes; patient reads |

Dates are the patient's local date in Pakistan time (UTC+5).

### Exercises

| Collection / document ID | Fields | Who can read / write |
|---|---|---|
| `library/{exerciseId}` | type, title, summary, steps[], reviewStatus (`demoUnreviewed` \| `approved`), approvedBy?, approvedAt?, active | Everyone signed in reads; admin writes |
| `assignments/{id}` | patientId, doctorId, exerciseId, timesPerDay, durationMinutes?, prompts[], targetHabit?, competingResponse?, note?, status (`active` \| `paused` \| `ended`), startDate | Linked doctor writes; patient reads |
| `exerciseLogs/{id}` | patientId, exerciseId, assignmentId?, source (`assigned` \| `self` \| `guide` \| `crisis`), startedAt, dateKey, durationSeconds, plannedSeconds?, completed | Patient writes; linked doctor reads. Activity only, no free text |
| `thoughtRecords/{id}` | patientId, logId, situation, thought, feeling, intensity (0–100), balancedThought, sharedWithDoctor, createdAt | Patient only, unless `sharedWithDoctor` is true |

### Doctor side

| Collection / document ID | Fields | Who can read / write |
|---|---|---|
| `alerts/{checkinId}_crisis` | patientId, type (`crisis`), source, createdAt, seen | Patient creates; linked doctor reads and marks seen. Fixed ID stops duplicates |
| `doctorNotes/{id}` | patientId, doctorId, text, createdAt | Linked doctor writes; patient reads |

Low-mood and missed check-in alerts are calculated live on the dashboard, not stored.

## Two transactions (proposal §6.9)

1. **Redeem invite code**: read the code, the patient's link and the doctor; check
   the code is active, not expired, the doctor is verified and the patient is not
   already linked; then create `links/{patientId}`, mark the code used and add one
   to the doctor's `patientCount`, all together or not at all.
2. **Daily check-in**: read today's check-in and the streak; stop if today's exists;
   otherwise write the check-in and update the streak together.

## Relationships

```
users (doctor) 1 ── 1 doctors
users (doctor) 1 ── * inviteCodes
users (doctor) 1 ── * links * ── 1 users (patient)        (one link per patient)
users (patient) 1 ── * checkins, exerciseLogs, thoughtRecords, questionnaires
assignments * ── 1 library
exerciseLogs * ── 0..1 assignments
```
