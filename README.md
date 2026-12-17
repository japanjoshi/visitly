# Visitly

A small offline-first field visit log built with Flutter. Visits are saved to SQLite on the device before sync is attempted, so recording work does not depend on a network response.

## Run

Requirements: Flutter 3.44 or newer and an iOS Simulator or Android emulator.

```sh
flutter pub get
dart run build_runner build
flutter run
```

## Use the sync demo

1. Add a visit from **Log a visit**. It is committed locally first.
2. Open **Sync settings** from the sliders icon.
3. Turn on **Simulate server outage**, then retry or add a visit. The local visit remains and shows **Needs retry**.
4. Turn the outage off or use **Retry pending visits**. A successful sync marks the visit as synced.

The fake service stores received visit IDs in a local receipt table. The visit UUID is reused as the idempotency key so retries do not create another receipt.

## Implementation

- Flutter and Material 3, with a restrained forest-green visual theme.
- Riverpod for state and dependency wiring.
- Drift / SQLite for local visits and fake remote receipts.
- A visit is saved before the asynchronous sync starts.
- Sync is attempted after save, on app launch/resume, and on manual retry.
- Interrupted `syncing` records are returned to a retryable state at startup.

## Tests and analysis

```sh
flutter analyze
flutter test
```

The tests cover required-field validation, persistence after closing and reopening SQLite, and sync failure/retry with the same idempotency key.

## Assumptions and limits

- One agent uses the device; authentication and multi-agent support are outside this take-home.
- Today's visits are shown newest first. Older unsynced visits stay eligible for sync.
- The sync service is an in-app simulator, not a real backend or proof of network transport.
- Sync is foreground-triggered; delivery after the operating system terminates the app is not guaranteed.
- Photo capture, advanced backoff, remote authentication, and background sync are deferred to protect the core flow.

## Next improvements

Add the optional shop-front photo after the core workflow, then expand the UI/integration coverage and replace the local fake with a real idempotent API.
