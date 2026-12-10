# users_api

Flutter application for Practices 11–13.

The project demonstrates:

- REST API integration
- JSON parsing
- repository pattern
- Provider state management
- local cache
- secure storage
- settings persistence
- permissions
- feature-first architecture
- dependency injection
- fake repositories
- unit tests
- widget tests
- layer checks

---

# Practice 13 — Where Things Go

## Project structure

```text
lib/
  main.dart

  core/
    api/
      api_client.dart
      api_exception.dart

    storage/
      secure_store.dart

  features/
    auth/
      auth_model.dart
      login_screen.dart

    profile/
      profile_screen.dart

    settings/
      settings_model.dart
      settings_screen.dart

    users/
      user.dart
      user_repository.dart
      users_cache.dart
      users_model.dart
      users_screen.dart
      user_detail_screen.dart

      widgets/
        user_tile.dart
        offline_banner.dart
        users_header.dart
        filter_row.dart
        empty_state.dart
        error_view.dart

test/
  fakes/
    fake_user_repository.dart

  features/
    users/
      user_test.dart
      users_model_test.dart
      user_repository_test.dart
      users_screen_test.dart

tool/
  check_layers.sh
```

---

## Architecture

The main dependency chain is:

```text
ApiClient
    ↓
HttpUserRepository
    ↓
UsersModel
    ↓
UsersScreen
```

`UserRepository` is an interface.

The production implementation is:

```dart
HttpUserRepository
```

The test implementation is:

```dart
FakeUserRepository
```

`UsersModel` receives `UserRepository` through its constructor.

This allows the same model to work with either a real HTTP repository or a fake repository.

---

## Repository interface

```dart
abstract interface class UserRepository {
  Future<UsersResult> getAll();

  Future<User> getById(int id);

  Future<User> create(User draft);
}
```

The real repository is created in `main.dart`.

The model does not create repository dependencies itself.

---

## Fake repository

`FakeUserRepository` is used for tests.

It can:

```text
return 2 fake users
simulate no connection
simulate artificial delay
```

Example:

```dart
FakeUserRepository(
fail: true,
)
```

---

## Tests

The project contains unit and widget tests.

### User model tests

Checks:

```text
valid JSON parsing
String id type error
numeric geo.lat type error
```

### UsersModel tests

Checks:

```text
successful load
failed load with NoConnectionException
```

### Repository tests

`MockClient` is used so tests do not access the real network.

Checks:

```text
404 -> NotFoundException
500 -> ServerException
SocketException -> NoConnectionException
invalid lat -> BadResponseException
```

### Widget test

Checks the offline screen and Retry action.

Expected offline state:

```text
No connection · Retry
```

After tapping Retry:

```text
CircularProgressIndicator
```

is displayed while loading.

---

## Bad API data

The API contract expects `geo.lat` to be a String:

```json
{
  "lat": "-37.3159"
}
```

If the server sends:

```json
{
  "lat": -37.3159
}
```

the repository converts the problem into:

```text
BadResponseException(
  'users: lat is not a String'
)
```

This prevents a raw parsing `TypeError` from leaking directly into the UI layer.

---

## Widget extraction

The large users screen was split into smaller widgets:

```text
UserTile
OfflineBanner
UsersHeader
FilterRow
EmptyState
ErrorView
```

`UserDetailScreen` was also moved into a separate file.

This keeps `UsersScreen` smaller and easier to test and maintain.

---

# Final verification

## dart format

Command:

```bash
dart format .
```

Result:

```text
Formatted successfully.
```

---

## flutter analyze

Command:

```bash
flutter analyze
```

Result:

```text
No issues found!
```

---

## flutter test

Command:

```bash
flutter test
```

Result:

```text
+10: All tests passed!
```

---

## Layer check

Linux/macOS/Git Bash:

```bash
bash tool/check_layers.sh
```

The expected result is no violations.

On Windows PowerShell the equivalent HTTP check is:

```powershell
Get-ChildItem lib -Recurse -Filter *.dart |
Select-String "package:http" |
Where-Object {
    $_.Path -notmatch "core\\api" -and
    $_.Path -notmatch "_repository\.dart"
}
```

Expected result:

```text
No output
```

Material layer check:

```powershell
Get-ChildItem lib -Recurse -Filter *.dart |
Select-String "package:flutter/material" |
Where-Object {
    $_.Path -match "_model\.dart|_repository\.dart|core\\api"
}
```

Expected result:

```text
No output
```

---

# Final checklist

- [x] Feature-first project structure
- [x] UserRepository interface
- [x] HttpUserRepository implementation
- [x] FakeUserRepository implementation
- [x] Constructor dependency injection
- [x] UsersModel depends on interface
- [x] HTTP code isolated from UI
- [x] UI imports isolated from model/repository/API layers
- [x] User parsing tests
- [x] UsersModel tests
- [x] MockClient repository tests
- [x] Widget test
- [x] Invalid `lat` scenario tested
- [x] Invalid `lat` mapped to BadResponseException
- [x] UsersScreen split into smaller widgets
- [x] No `print` debugging
- [x] `flutter analyze` passes
- [x] All tests pass
- [x] Layer checks pass