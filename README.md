# FitTrack

A fitness tracking app built with Flutter and Firebase, featuring a custom
design system, English/Arabic localization, and per-user cloud persistence.

## Features

- **Auth** — Splash → Onboarding → Sign Up / Login → Home, with session restore
- **Cloud data** — profile at `users/{uid}`, activities at `users/{uid}/activities/{activityId}`
- **Activity log** — add, edit, delete, with real-time history
- **Tracking** — steps, calories, workout duration, activity detection
- **Weekly progress** — 7-day chart and daily summaries
- **Localization** — English / Arabic with RTL
- **Theming** — light, dark and system modes, persisted
- **Navigation** — side drawer with active-item highlighting and profile header

## Getting started

```bash
flutter pub get
flutter gen-l10n
flutter run
```

Quality checks:

```bash
flutter analyze
flutter test
```

## Project structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   ├── localization/
│   ├── providers/
│   ├── router/
│   ├── theme/
│   └── utils/
├── features/
│   ├── activity/
│   │   ├── data/repositories/
│   │   └── presentation/
│   │       └── widgets/
│   ├── auth/
│   │   ├── data/
│   │   └── presentation/
│   │       └── widgets/
│   ├── home/
│   │   └── presentation/
│   │       └── widgets/
│   └── profile/
│       └── data/
├── models/
├── services/
└── widgets/
    └── navigation/
```

| Area | Responsibility |
| --- | --- |
| `main.dart` | Bootstrap: bindings, Firebase init, `runApp` |
| `app.dart` | `MaterialApp` configuration |
| `core/constants/` | Design tokens: colors, spacing, radii, shadows, fonts, type scale |
| `core/theme/` | Color schemes, component themes, `ThemeData` assembly |
| `core/providers/` | App-wide provider wiring |
| `core/router/` | Named routes |
| `core/localization/` | Locale provider |
| `core/utils/` | Exercise type helpers |
| `features/activity/data/repositories/` | `ActivityRepository` — Firestore CRUD |
| `features/activity/presentation/` | Add, edit, history and weekly progress screens |
| `features/auth/data/` | `AuthService` |
| `features/auth/presentation/` | Splash, onboarding, login, sign up |
| `features/home/presentation/` | Home and settings |
| `features/profile/data/` | `UserModel`, `ProfileProvider` |
| `models/` | `FitnessEntry` |
| `services/` | Step counter, activity recognition |
| `widgets/` | Shared components and the navigation drawer |

State management uses `provider`. Screens hold no Firestore logic; all
persistence goes through `AuthService` and `ActivityRepository`.

## Design system

Every color, size, radius and shadow is a token in
`lib/core/constants/app_constants.dart`, referenced by all screens and shared
components — no hardcoded values.

- **Palette** — Coral `#E8503F` primary, Gold `#C4841D` secondary,
  Rose `#D9538A` tertiary, with semantic success, warning and error colors,
  over warm stone neutrals. Light and dark schemes are defined explicitly in
  `core/theme/app_color_schemes.dart`.
- **Typography** — **Inter** for Latin, **Cairo** for Arabic. Both are bundled
  in `assets/fonts/` and declared under `fonts:` in `pubspec.yaml`, so text
  renders correctly offline and on first paint with no network request.
- **Shape** — one radius scale (8 / 12 / 16 / 20 / 24 / pill).
- **Elevation** — soft multi-layer shadows via `AppShadows`.
- **Spacing** — 4pt rhythm via `AppSpacing`, with semantic values such as
  `screenPadding`, `sectionGap` and `cardPadding`.

## Firebase setup

The app targets Firebase project `fittrack-728fa`
(`android/app/google-services.json`, `lib/firebase_options.dart`, `.firebaserc`).

1. Enable **Authentication → Email/Password**.
2. Create the Firestore database.
3. Publish `firestore.rules` to that project.

### Data model

| Path | Contents |
| --- | --- |
| `users/{uid}` | `uid`, `name`, `email`, `createdAt` |
| `users/{uid}/activities/{activityId}` | `exerciseType`, `duration`, `calories`, `steps`, `date`, `createdAt` |

Passwords are only ever handled by Firebase Auth and are never written to
Firestore.

### Security rules

Each signed-in user can access only their own documents:

```text
match /users/{userId} {
  allow read, write: if request.auth != null
                     && request.auth.uid == userId;

  match /activities/{activityId} {
    allow read, write: if request.auth != null
                       && request.auth.uid == userId;
  }
}
```

Publish with the Firebase CLI:

```bash
npm install -g firebase-tools
firebase login
firebase use fittrack-728fa
firebase deploy --only firestore:rules
```

Or paste the contents of `firestore.rules` into
**Firestore Database → Rules → Publish** in the Firebase console.

Until the rules are published, Firestore reads and writes fail with
`PERMISSION_DENIED`.

## Localization

Strings live in `l10n/app_en.arb` and `l10n/app_ar.arb` and are generated with
`flutter gen-l10n` into `lib/generated/`. Add a key to both files, then re-run
the generator. The locale is switchable in Settings and persisted.

## Step counter

Step counting uses the `pedometer` package. Android emulators usually have no
step-counter sensor; the app detects this and shows a localized
"Step counter unavailable" notice instead of an error, and continues to work
using manually logged activities. Physical devices with the sensor are tracked
automatically.

## Tests

`test/widget_test.dart` covers the shared presentation layer, which has no
Firebase dependency: the drawer scaffold, the activity form, and the stat,
progress, badge, section and empty-state components. Screens that build an
`AuthService` or `ActivityRepository` require a live Firebase app and are
verified on device.
