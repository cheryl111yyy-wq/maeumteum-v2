# Week 13 Setup

## Project

- Base app: `마음틈`
- Week 11 chat app is reference material only.
- Week 13 starts from the existing `마음틈` project.

## Step 0 Status

- Project structure contains `lib`, `android`, `ios`, `mock_server`, and `pubspec.yaml`.
- Flutter dependency resolution succeeds with `flutter pub get --offline`.
- Mock server dependencies are locked and installed.
- `npm start` serves `db.json` on `0.0.0.0:3000`.
- `GET /bootstrap` returns HTTP 200.
- `docs/loop_log.md` is ready for the Week 13 loops.
- A local Git baseline exists on `main`.

## Environment Check

- Flutter: 3.47.5, stable
- Dart: 3.13.4
- Chrome: available
- Android toolchain: not available; Android SDK was not found
- Android physical device: not connected
- Xcode: installation incomplete
- CocoaPods: not installed
- Network: restricted in the current Codex execution environment

## Before Loop 0

1. Install Android Studio or configure an existing Android SDK.
2. Run `flutter doctor -v` and confirm the Android toolchain is working.
3. Connect an Android phone with USB debugging enabled.
4. Confirm that `flutter devices` lists the phone.
5. Add the personal GitHub repository as `origin`.

## Loop 0 Commands

Terminal 1:

```bash
cd mock_server
npx json-server@0.17.4 db.json --host 0.0.0.0 --port 3000
```

Terminal 2:

```bash
ipconfig getifaddr en0
flutter devices
flutter run -d <device-id> \
  --dart-define=API_BASE_URL=http://<computer-ip>:3000
```

## Loop 0 Completion

- `flutter devices` lists the physical phone.
- The phone can open `http://<computer-ip>:3000/bootstrap`.
- The app opens on the physical phone.
- The device model, OS version, mode, and server address are recorded.
- The Loop 0 row in `docs/loop_log.md` is completed.
