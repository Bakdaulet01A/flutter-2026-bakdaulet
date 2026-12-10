# Lab 2 — Practice 15 Level 1 checklist

Everything here is for the Lab 2 repository, which does not exist yet.
Nothing is ticked until it has actually been done.

## Repository
- [ ] Descriptive name (like `students-app`, not `lab2_final_v3`)
- [ ] One-sentence description
- [ ] Three topics: `flutter`, `dart`, `provider`
- [ ] Public
- [ ] README from `README_template.md`, all brackets replaced
- [ ] Two screenshots in `docs/`: the list and the error or offline state
- [ ] `features/`, `core/`, `test/` visible at the top of the tree

## History (run inside the Lab 2 repository)

```
git log --all --diff-filter=A --name-only --pretty=format: | grep -i -E "key\.properties|\.jks$|\.keystore$|/build/"
```

- [ ] The command prints nothing
- [ ] `git log --oneline` reads like a plan, or a "Decisions" section is in the README

## Release
- [ ] Tag and title `v[version from pubspec]`, for example `v1.0.1`
- [ ] `app-arm64-v8a-release.apk` attached
- [ ] Built with `flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols --dart-define-from-file=env/prod.json`
- [ ] Symbols archived with the build (not committed)
- [ ] Installed from the file on a real phone, on mobile data

## Lecture 14 pre-release checklist (14 boxes)

Identity and version
- [ ] applicationId final, reverse-domain
- [ ] version name bumped if users should notice; `+N` bumped always
- [ ] app name and icon are mine, not "lab2" and the Flutter logo
- [ ] splash configured for Android 12+

Code and config
- [ ] `flutter analyze`: 0; `dart format`: clean; `flutter test`: green
- [ ] no `print()`; logs gated by `kDebugMode`
- [ ] no secrets in code or repo; env file gitignored
- [ ] permissions: only what is used
- [ ] https only; timeout on every request

Build and test
- [ ] release build with the production `--dart-define`
- [ ] `--obfuscate` + `--split-debug-info`; symbols archived
- [ ] installed from the APK on a real phone, on mobile data
- [ ] first launch, offline launch, a denied permission, rotate
- [ ] About screen shows the right version and host

## Already checked in the course repository (`flutter-2026-bakdaulet`), 2026-12-10
- `git log --all --diff-filter=A --name-only` finds no `key.properties`, `.jks`,
  `.keystore` or `build/` files in any commit.
- `users_api_practice14/android/.gitignore` ignores `key.properties`, `**/*.keystore`, `**/*.jks`.
- Note: `users_api_practice14/` is not committed yet, so the history check does not cover it.
