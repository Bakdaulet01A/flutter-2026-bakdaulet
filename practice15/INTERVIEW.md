# Interview preparation — Practice 15

All file references point to real code. Paths starting with `lib/`, `test/`, `android/`,
`env/` or `docs/` are in the Lab 2 repository, Travel Planner
(github.com/Bakdaulet01A/-travel-planner, local folder `lab2/`).

---

## Level 3 — Twenty questions in three sentences

> **Note: this question list is reconstructed.** The Lecture 15 slides with the official
> junior question bank were not available. The twenty questions below were put together
> from Lecture 14 (Build and release), the earlier practices, the Lab 2 code and the
> Practice 15 brief. Questions 10 (watch / read / select) and 14 (JSON int vs double)
> are fixed by the Practice 15 brief.
>
> Rule for every answer: sentence 1 = definition, sentence 2 = where it is in my code,
> sentence 3 = one level deeper. Then stop.
>
> `★` = took longer than 40 seconds or started with "it depends" in pair practice.
> No stars yet: they are added after the real pair practice, not before.
>
> These answers are a written reference. For the interview I rehearse them out loud in
> my own words and correct anything that sounds memorised.

**1. StatelessWidget vs StatefulWidget**
A StatelessWidget only turns its constructor arguments into UI, while a StatefulWidget has a separate `State` object that lives across rebuilds and can hold changing data.
In Lab 2 `lib/features/trips/trip_form_screen.dart` is stateful because it owns the form key, four `TextEditingController`s and a `_dirty` flag.
The widget object itself is immutable and recreated on every rebuild, so the mutable data must live in `State`, which Flutter keeps as long as the element stays in the same place in the tree.

**2. setState**
`setState` tells Flutter that the data of this `State` changed and that `build` must run again on the next frame.
In `lib/features/trips/trip_form_screen.dart` the form calls `setState(() => _dirty = true)` on the first edit, so leaving the screen can ask about unsaved changes.
It only marks this one element dirty, so data that several screens need (trips, countries, settings) lives in a `ChangeNotifier` instead of `setState`.

**3. Widget lifecycle: initState and dispose**
`initState` runs once when the `State` is created, and `dispose` runs once when it is removed from the tree for good.
In `lib/features/catalogue/catalogue_screen.dart` `dispose` cancels the search debounce `Timer` and disposes the search controller, and `trip_form_screen.dart` disposes all its controllers in a loop.
Anything started by a `State` (a timer, a controller, a subscription) needs a matching line in `dispose`, otherwise it leaks or fires on a widget that no longer exists.

**4. Future, async and await**
A `Future` is a value that will be ready later, and `await` pauses an `async` function until that value or an error arrives, without blocking the UI.
In `lib/features/catalogue/countries_model.dart` `search()` awaits the repository and catches `on ApiException`, then sets `fromCache`, the items or the error.
Dart runs on one thread with an event loop, so `await` gives control back to the loop and frames keep being drawn while the HTTP request is waiting.

**5. FutureBuilder, and why the future is a field**
`FutureBuilder` rebuilds its child for each state of a future: waiting, done with data, or done with an error.
In `lib/features/settings/about_screen.dart` the future is a field, `late final Future<PackageInfo> _info = PackageInfo.fromPlatform()`, with the comment "Created once here, never in build".
If the future were created inside `build`, every rebuild (a theme change, a keyboard opening) would start the call again and reset the builder to waiting.

**6. Timer and debounce**
A `Timer` runs a callback once after a delay, and a debounce restarts that timer on every event so the work runs only after the user stops.
In `lib/features/catalogue/catalogue_screen.dart` typing in the search field restarts a 400 ms `Timer` before `CountriesModel.search` is called, so countries.dev gets one request instead of one per letter.
The timer is cancelled in `dispose`, because a timer that fires after the screen is gone would call `context.read` on an unmounted widget.

**7. mounted**
`mounted` is a `State` property that is true while the `State` is still in the widget tree.
In `lib/features/trips/trip_form_screen.dart` the save code checks `if (saved == null || !mounted) return;` after the `await`, and pops only `if (leave && mounted)`.
After any `await` the user may have left the screen, so `setState` or `Navigator.pop(context)` must come after a `mounted` check, or the async work should live in a model that has no context.

**8. ChangeNotifier**
`ChangeNotifier` is a class that keeps a list of listeners and calls them when `notifyListeners()` is called.
`lib/features/catalogue/country_detail_model.dart` extends it and calls `notifyListeners()` only `if (!_disposed)`, and `CountriesModel` uses the same guard.
The guard matters because the user can leave the screen before the HTTP answer arrives, which is exactly what the test `leaving the screen mid-load drops the late answer (R12)` in `test/features/catalogue/country_detail_model_test.dart` checks.

**9. Provider and where to put it**
`ChangeNotifierProvider` creates a model, makes it available to the widgets below it, and disposes it when the provider is removed.
In `lib/main.dart` a `MultiProvider` above the app provides `Provider<CountryRepository>.value`, `SettingsModel`, `AuthModel`, `CountriesModel` and `TripsModel`.
It must sit above `MaterialApp` because every pushed route is a child of the `Navigator` inside `MaterialApp`, so a provider placed inside one screen is not visible from the next one.

**10. watch, read and select** (fixed by the brief)
`context.watch<T>()` gets the model and rebuilds the widget when it notifies, `context.read<T>()` gets it once without listening, and `context.select` listens to only one value from it.
In Lab 2 `lib/features/catalogue/catalogue_screen.dart` uses `context.watch<CountriesModel>()` in `build` and `context.read<CountriesModel>().search(...)` in callbacks, and `lib/features/home/trips_badge.dart` uses `context.select<TripsModel, int>((m) => m.count)`.
`watch` belongs in `build` and `read` in callbacks like `onPressed`, because a callback must not subscribe, and `select` compares the selected value so the badge does not rebuild when a trip is edited but the count stays the same.

**11. Repository pattern**
A repository is a class that hides where data comes from behind an interface, so the rest of the app asks for countries or trips and does not know about HTTP, JSON or files.
In Lab 2 each resource has an `abstract interface` repository with an `Http…` and a `Fake…` implementation, for example `lib/features/catalogue/country_repository.dart`, `http_country_repository.dart` and `fake_country_repository.dart`, and `lib/main.dart` picks one by `Env.useFakes`.
Because the models receive the interface through their constructors, the tests and the offline defence mode swap the implementation without changing a line of the models or screens.

**12. HTTP requests with the http package**
The `http` package sends HTTP requests and returns a response with a status code and a body.
`lib/core/api/api_client.dart` is the only class that talks HTTP: it builds URLs with `Uri.https(host, path, query)`, sends with a 10-second timeout, and adds `Authorization: Bearer` only when it was given a `SecureStore`.
There is one `ApiClient` per host, so only the MockAPI client carries the token and countries.dev and DummyJSON never see it, which `test/core/api/api_client_test.dart` checks with `adds the Bearer token from secure storage`.

**13. Typed errors with a sealed class**
A `sealed` class has a fixed list of subclasses known to the compiler, so a `switch` over it must handle every case.
`lib/core/api/api_exception.dart` defines `ApiException` with `NoConnectionException`, `UnauthorizedException`, `NotFoundException`, `ClientErrorException`, `ServerException` and `BadResponseException`, and `ApiClient` maps `SocketException`, `TimeoutException` and `http.ClientException` to `NoConnectionException`.
The UI never sees a raw `SocketException` or `FormatException`, and if a new subclass is added the compiler points to every `switch` that does not handle it yet.

**14. JSON int vs double** (fixed by the brief)
`jsonDecode` turns `2500` into a Dart `int` and `2500.5` into a `double`, and both are subtypes of `num`.
In `lib/features/trips/trip.dart` the budget is read as `json.read<num>('budget').toDouble()`, because MockAPI returns `"budget": 2500` as a JSON integer.
With `json['budget'] as double` the app crashes with "type 'int' is not a subtype of type 'double' in type cast", which I planted on purpose and traced in `docs/trace.md`, and the test `an int budget becomes double` in `test/features/trips/trip_test.dart` now guards it.

**15. shared_preferences vs secure storage**
`shared_preferences` stores small, non-secret values as plain key-value pairs, and `flutter_secure_storage` stores secrets encrypted with the platform keystore.
In Lab 2 `lib/features/settings/settings_model.dart` saves dark mode, the default region and the profile photo path with `SharedPreferences`, and `lib/core/storage/secure_store.dart` keeps the DummyJSON token with `FlutterSecureStorage`.
The preferences file can be read on a rooted phone or from a backup, so a token there is a leak, while secure storage uses the Android Keystore or the iOS Keychain.

**16. Offline cache**
An offline cache is a local copy of the last good server response that the app shows when the network is not available.
`lib/features/catalogue/country_cache.dart` writes the countries to a JSON file with a `savedAt` time, and `HttpCountryRepository` falls back to it on `NoConnectionException`; the catalogue then shows `OfflineBanner(savedAt: ...)`.
If there is no cache the repository rethrows `NoConnectionException`, so the screen shows the error with Retry instead of an empty list that looks like "no countries", and both paths are tested in `test/features/catalogue/http_country_repository_test.dart`.

**17. Unit tests vs widget tests**
A unit test checks a function or a class with no UI, and a widget test builds widgets in a test environment and checks what is on the screen after taps and frames.
Lab 2 has 48 tests: for example `test/features/trips/trip_rules_test.dart` tests the form rules as plain functions, and `test/features/catalogue/catalogue_screen_test.dart` checks the error state with Retry and the offline banner.
Widget tests run in a fake-async zone where timers only move on `tester.pump()`, so logic that can be a plain function, like the rules moved into `lib/features/trips/trip_rules.dart` in v1.0.1, is cheaper and faster to test as a unit test.

**18. Build modes: debug, profile, release**
Debug is JIT-compiled with hot reload and assertions, release is AOT-compiled native code without debugging tools, and profile is release with performance hooks for DevTools.
In Lab 2 `lib/core/env.dart` turns `kReleaseMode` and `kProfileMode` into `Env.buildMode` for the About screen, and `ApiClient` logs requests only in `kDebugMode`.
These flags are compile-time constants, so the logging code is removed from the release build, and the APK on the Release was built with `--obfuscate --split-debug-info`, which means its crash logs need the archived symbols.

**19. --dart-define and environments**
`--dart-define` passes a value into the build, and the code reads it as a compile-time constant with `String.fromEnvironment` or `bool.fromEnvironment`.
In Lab 2 `lib/core/env.dart` is the only place that reads `ENV`, `API_HOST`, `API_BASE_PATH`, `COUNTRIES_HOST`, `AUTH_HOST` and `USE_FAKES`, and the release is built with `--dart-define-from-file=env/prod.json`.
The value is baked in at build time, so it cannot be switched from a settings screen at runtime, and real secrets still do not belong in it because a release APK can be decompiled.

**20. Version number and release signing**
In `version: 1.0.1+2` the part before `+` is the version name for people and the number after it is the build number that the store requires to always go up.
Lab 2 `pubspec.yaml` has `1.0.1+2`, and `android/app/build.gradle.kts` sets `applicationId = "kz.bakdaulet.travelplanner"` and reads the signing settings from the gitignored `android/key.properties`.
Android installs an update only if it is signed with the same key, so the keystore is never committed (only `key.properties.example` is in git) and must be backed up, because losing it means the app cannot be updated.

---

## Level 5 — Three stories

### 1. A bug in five beats — the catalogue API disappeared

- **Symptom.** In Lab 2 the catalogue was built on REST Countries v3.1; when I connected
  the real APIs, the catalogue did not load countries — the API answered
  "version deprecated", and its next version needs an API key.
- **Wrong first guess.** _[TODO — my own words: what I suspected first. Do not fill in
  with a guess I did not actually make.]_
- **What actually found it.** The response body of the real API: it said
  "version deprecated" (recorded in the Lab 2 README). _[TODO — confirm in my own words
  how I saw it: in the app, in the logs or in Postman.]_
- **The fix.** On 2026-12-10 the catalogue moved to countries.dev. The change stayed in
  the HTTP side — `lib/features/catalogue/http_country_repository.dart`, the country JSON
  parsing and `COUNTRIES_HOST` in `lib/core/env.dart`; the models and screens depend only
  on the `CountryRepository` interface, and the fake repository kept the app usable
  offline the whole time.
- **The habit.** Before building on an API I call every endpoint in Postman first and keep
  the evidence (`docs/postman.md`, 13 requests), and I keep each API behind its own
  repository interface so it can be replaced in one file.

### 2. A design decision — one `ApiClient` per host, the token only for MockAPI

- **Decision.** `lib/core/api/api_client.dart` is created once per host. Only the MockAPI
  client gets the `SecureStore`, so only it sends `Authorization: Bearer`; the countries.dev
  and DummyJSON clients never send the token.
- **Alternative.** One shared client for all three APIs that adds the token to every
  request — less wiring in `lib/main.dart`.
- **What the alternative would have cost.** The user's token would go to two third-party
  servers that do not need it. With one client per host the rule is enforced by
  construction, and `test/core/api/api_client_test.dart` checks that the token is added
  from secure storage.

### 3. One thing I would do differently in Lab 2

I would script the release build so that the APK and its obfuscation symbols are
archived together from the very first release. For v1.0.0 I built with `--obfuscate` but
did not keep the symbols, so a crash log from the v1.0.0 APK can never be turned back
into file names and line numbers (`docs/requirements.md`, R43). From v1.0.1 the symbols
are attached to the Release (`symbols-1.0.1.zip`); in the next project the build script
will fail if the symbols folder is not archived next to the APK.
