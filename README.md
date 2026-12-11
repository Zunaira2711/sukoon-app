# Sukoon

A mobile platform that connects verified psychiatrists with their patients:
clinician-approved therapy exercises, daily check-ins, progress charts,
alerts and a crisis screen. Individual project by Zunaira Fahim, IBA Karachi.

## Repository layout

| Folder | What it holds |
|---|---|
| [`mobile/`](mobile/) | The Flutter app: patient app, doctor dashboard and admin panel in one app with three roles |
| [`backend/`](backend/) | Firebase setup: security rules, indexes, emulator config, demo seed script |
| [`database/`](database/) | Database design: every Firestore collection, its fields and who can read or write it |

## Tech stack

Flutter · Riverpod · Firebase Authentication · Cloud Firestore · fl_chart.
Clean Architecture with feature-first folders (proposal §6.8).

The first version is a demo build that runs on the Firebase Local Emulator Suite.
