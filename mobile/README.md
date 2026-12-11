# mobile/ · Flutter app

One app, three roles: **patient**, **doctor**, **admin**.

## Folders

```
lib/
├── app/          theme, routes, the screen that picks a panel by role, panels (shells)
├── core/         shared code: errors, results, clock, config, shared widgets
└── features/     one folder per feature
    └── <feature>/
        ├── domain/        pure Dart: the rules (no Flutter, no Firebase)
        │   ├── entities/      the things the app is about (user, check-in…)
        │   ├── repositories/  contracts: WHAT the feature needs
        │   └── usecases/      actions with their rules
        ├── data/          talks to Firebase
        │   ├── models/        Firestore document <-> entity
        │   ├── datasources/   the actual Firebase calls
        │   └── repositories/  implements the contract
        └── presentation/  what the user sees
            ├── providers/     Riverpod wiring
            ├── screens/
            └── widgets/
test/             mirrors lib/; fakes/ holds in-memory repositories
```

Features: auth, linking, checkin, exercises, progress, crisis, alerts,
doctor_dashboard, admin, weekly_summary (optional), guide (optional).

`.gitkeep` files only keep empty folders in Git. Delete each one once the
folder has a real file in it.
