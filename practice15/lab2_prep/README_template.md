<!--
Lab 2 README, ready to copy into the Lab 2 repository once Lab 2 exists.
Replace every [bracket]. Keep the order: it is the order a reviewer reads in.
Do not fill the test count from memory: run `flutter test` and copy the number.
-->

# [App name] — a Flutter REST client

[One sentence: what it is and who it is for.]

| ![list](docs/list.png) | ![offline](docs/offline.png) |
|---|---|

## Run it

```
flutter pub get
flutter run --dart-define=USE_FAKES=true        # no network needed
flutter run --dart-define-from-file=env/prod.json
```

Release APK (arm64): see **Releases** → v[1.0.1] — install on any Android phone.

## Architecture (five lines)

- `features/<name>/` — screen, ChangeNotifier, repository, per feature
- `core/api/` — ApiClient: Uri.https, 10 s timeout, sealed ApiException
- repositories behind interfaces; fakes for tests and demo mode
- storage: shared_preferences (settings), secure storage (token), file cache
- `flutter test`: [N] tests — models, error mapping, one widget test

## Decisions

<!-- Only if `git log --oneline` does not read like a plan: write the plan here. -->
- [Why provider and not setState for shared state]
- [Why the repository takes an http.Client / ApiClient through its constructor]
- [Why there is a fake repository]

## Team

| Area | Owner | Reviewer |
|---|---|---|
| [feature] | [name] | [name] |
