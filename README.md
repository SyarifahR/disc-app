# Work Style Quizzes

A small Flutter app with two short quizzes about how you work: a **DISC work style** quiz and a **Personality type** quiz. Enter your name, answer 24 questions, and get your result with a chart, a short description and practical work tips. Results are saved to your history and can be shared as an image.

Built for Android, the web (including iPhone Safari) and iOS from one Flutter codebase.

**[Try the live demo](https://disc.norsyarifah.my)** · **[Download the Android APK](../../releases/latest)**

## Screenshots

| Home | Quiz | DISC result | Personality result | History |
| :---: | :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/home.png" width="180" alt="Home screen with name field and the two quizzes"> | <img src="docs/screenshots/quiz.png" width="180" alt="Quiz question with five answer options"> | <img src="docs/screenshots/disc-result.png" width="180" alt="DISC result with a bar chart of D, I, S and C scores"> | <img src="docs/screenshots/personality-result.png" width="180" alt="Personality result with a four-letter type and preference bars"> | <img src="docs/screenshots/history.png" width="180" alt="History list of saved results"> |

## Features

- **Two quizzes, one flow.** DISC work style (Dominance, Influence, Steadiness, Conscientiousness) and Personality type (four preference pairs: E/I, S/N, T/F, J/P). 24 questions each, one question per screen, with a progress bar and back/next.
- **DISC result.** Scores for D, I, S and C as a bar chart, your main style (or a blend of two, or a balanced mix), a short description and work tips.
- **Personality result.** A four-letter type with a bar per preference pair, showing the percentage and how clear the preference is (Even, Slight, Moderate or Clear).
- **No sign-up.** The app asks for your first name only. Each device is signed in anonymously in the background, so results stay private to that device.
- **History.** Every result is saved with your name and the date and time. Open any past result again, or delete it after confirming.
- **Save as image.** Turn a result into a PNG card: downloaded on desktop, shared through the share sheet on phones (Save Image puts it in Photos on iPhone).
- **Runs without a backend.** Without Firebase settings, results are saved on the device instead, which keeps local development simple.

All questions, type titles and descriptions were written from scratch for this app. The quizzes are for self-reflection and team conversations; they are not scientific assessments and should not be used for hiring or performance decisions.

## Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter 3.50 (stable), Dart 3.14 |
| State management | Riverpod 3 |
| Backend | Firebase: anonymous Authentication and Cloud Firestore, protected by security rules; App Check with Fraud Defense (reCAPTCHA Enterprise) on the web |
| Charts | fl_chart |
| Sharing | share_plus (Android and iOS), Web Share API (mobile browsers) |
| Local storage | shared_preferences |
| Design | Material 3, Barlow font, Material Symbols Rounded icons |
| Platforms | Android (APK), Web (deployed on Vercel), iOS (project included) |

## How it works

- Questions live in local JSON files (`assets/tests/disc.json`, `assets/tests/personality.json`), not in the database.
- Each result is stored at `disc_users/{uid}/results/{id}` in Firestore. The security rules in [`firebase/firestore.rules`](firebase/firestore.rules) only let a device read, create and delete its own results, check every field on create, and block edits.
- Personality scoring: each answer leans towards one letter of its pair, and the type takes the letter each pair leans towards (ties go to the first letter).

## Run it locally

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel).

```bash
git clone <this repository>
cd <repository folder>
flutter pub get
```

**Without Firebase (results saved on the device only):**

```bash
flutter run
```

**With Firebase:**

1. Create a Firebase project, then enable **Authentication → Sign-in method → Anonymous** and create a **Firestore** database.
2. Paste the contents of `firebase/firestore.rules` into **Firestore → Rules** and publish.
3. Register a Web app (and an Android or iOS app if needed) in Project settings.
4. Copy `env.example.json` to `env.json` and fill in the values from Firebase. `env.json` is ignored by git.
   Optional: for App Check on the web, create a Fraud Defense (reCAPTCHA Enterprise) website key, register it for the web app under **App Check**, and put it in `FIREBASE_RECAPTCHA_SITE_KEY`. Leave it empty to skip App Check.
5. Run:

```bash
flutter run --dart-define-from-file=env.json
```

### Build

```bash
flutter build web --dart-define-from-file=env.json
flutter build apk --release --split-per-abi --dart-define-from-file=env.json
```

The release APK is signed with your own key when `android/key.properties` exists (copy `android/key.properties.example` and fill it in). Without it, release builds use the debug key. `key.properties` and keystore files are ignored by git.

Building the iOS app needs a Mac with Xcode.

### Deploy the web app

The web app is deployed on Vercel from this repository. [`vercel.json`](vercel.json) runs [`tool/vercel_build.sh`](tool/vercel_build.sh), which installs Flutter, writes `env.json` from the project's environment variables (the same keys as `env.example.json`) and builds `build/web`.

### Tests

```bash
flutter test
```

## Project structure

```
lib/
  core/       theme, constants and shared widgets
  data/       models, repositories and Firebase config
  features/
    home/     name field and quiz list
    quiz/     test intro and quiz screen, shared by both quizzes
    result/   DISC and personality results, save as image
    history/  saved results
assets/tests/ quiz questions (JSON)
firebase/     Firestore security rules
tool/         Vercel build script
```

## Author

Built by **Syarifah Radzi**, Web & Mobile App Developer.

## Copyright

© 2026 Syarifah Radzi. All rights reserved.

The code is public so you can read it, and run it on your own computer to try it, as part of my portfolio. Please ask before using it for anything else. See [LICENSE](LICENSE).
