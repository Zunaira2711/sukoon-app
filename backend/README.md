# backend/ · Firebase

Sukoon has no custom server. Firebase is the backend:

- **Firebase Authentication**: accounts and sign-in.
- **Cloud Firestore**: the database (design in [`../database/`](../database/)).
- **Security rules** (`firestore.rules`): the server-side checks, e.g. a doctor
  can read only their linked patients' data.

For the demo everything runs locally on the Firebase Local Emulator Suite, with
the project ID `demo-sukoon` (no real Firebase project or billing needed).

```bash
npm install -g firebase-tools        # once; needs Node.js and Java 11+
cd backend
firebase emulators:start --project demo-sukoon
```

Emulator UI: http://localhost:4000 · Firestore: 8080 · Auth: 9099

`scripts/` will hold the demo seed script (demo accounts and sample data).
