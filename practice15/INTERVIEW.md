# Interview preparation — Practice 15

All file references point to code that exists in this repository
(`students_async/`, `shop/`, `users_api_practice14/`). Lab 2 is not finished yet;
when it is, the references will be moved to the Lab 2 files.

---

## Level 3 — Twenty questions in three sentences

> **Note: this question list is reconstructed.** The Lecture 15 slides with the official
> junior question bank were not available. The twenty questions below were put together
> from Lecture 14 (Build and release), the earlier practices, the code in this repository
> and the Practice 15 brief. Questions 10 (watch / read / select) and 14 (JSON int vs
> double) are fixed by the Practice 15 brief.
>
> Rule for every answer: sentence 1 = definition, sentence 2 = where it is in my code,
> sentence 3 = one level deeper. Then stop.
>
> `★` = took longer than 40 seconds or started with "it depends" in pair practice.
> No stars yet: they are added after the real pair practice, not before.
>
> These answers are a written reference. For the interview I rehearse them out loud in
> my own words and correct anything that sounds memorised.

Unless another folder is named, paths are inside `users_api_practice14/`.

**1. StatelessWidget vs StatefulWidget**
A StatelessWidget only turns its constructor arguments into UI, while a StatefulWidget has a separate `State` object that lives across rebuilds and can hold changing data.
In `practice15/warmups/warmup3_form/lib/main.dart` the `SignUpScreen` is stateful because it owns two `TextEditingController`s and the submitted value.
The widget object itself is immutable and recreated on every rebuild, so the mutable data must live in `State`, which Flutter keeps as long as the element stays in the same place in the tree.

**2. setState**
`setState` tells Flutter that the data of this `State` changed and that `build` must run again on the next frame.
In `students_async/lib/students_future_screen.dart` the `_retry` method calls `setState` to assign a new future, so the `FutureBuilder` shows loading again.
It does not rebuild immediately and it only marks this one element dirty, so state that many screens need goes into a `ChangeNotifier` instead of `setState`.

**3. Widget lifecycle: initState and dispose**
`initState` runs once when the `State` is created, and `dispose` runs once when it is removed from the tree for good.
In `practice15/warmups/warmup3_form/lib/main.dart` the controllers are created with the `State` and disposed in `dispose`, and `students_async/lib/countdown_screen.dart` starts its stream subscription in `initState`.
Anything that is started in `initState` (a subscription, a controller, a timer) needs a matching line in `dispose`, otherwise it leaks and can call `setState` on a dead widget.

**4. Future, async and await**
A `Future` is a value that will be ready later, and `await` pauses an `async` function until that value or an error arrives, without blocking the UI.
In `lib/features/users/users_model.dart` the `load()` method awaits `_repo.getAll()` and wraps it in `try / on ApiException / finally`.
Dart runs on one thread with an event loop, so `await` gives control back to the loop and frames keep being drawn while the HTTP request is waiting.

**5. FutureBuilder, and why the future is a field**
`FutureBuilder` rebuilds its child for each state of a future: waiting, done with data, or done with an error.
In `students_async/lib/students_future_screen.dart` the future is stored in a `late Future<List<Student>> _future` field that is set in `initState` and passed to the builder.
If the future were created inside `build`, every rebuild (a theme change, a keyboard opening) would start a new request and reset the builder to loading.

**6. Stream and StreamBuilder**
A `Stream` delivers many values over time, and `StreamBuilder` subscribes to it and rebuilds on every new value.
In `students_async/lib/countdown_screen.dart` the countdown can be shown with a `StreamBuilder` or with a manual `StreamSubscription` that is cancelled in `dispose`.
`StreamBuilder` cancels its subscription itself when it is disposed, but a manual `listen` keeps running until `cancel()` is called, which is how `setState() called after dispose()` happens.

**7. mounted**
`mounted` is a `State` property that is true while the `State` is still in the widget tree.
In `students_async/lib/countdown_screen.dart` the code checks `if (!mounted)` before it updates the screen after an asynchronous gap.
After any `await` the user may have left the screen, so `setState` or `context` use must come after a `mounted` (or `context.mounted`) check, or the async work should live in a model that has no context.

**8. ChangeNotifier**
`ChangeNotifier` is a class that keeps a list of listeners and calls them when `notifyListeners()` is called.
`lib/features/users/users_model.dart` extends it and calls `notifyListeners()` once when loading starts and once in `finally` when it ends.
The model knows nothing about widgets, so it can be tested as plain Dart in `test/features/users/users_model_test.dart`, and notifying twice gives the UI a loading state and a result state.

**9. Provider and where to put it**
`ChangeNotifierProvider` creates a model, makes it available to the widgets below it, and disposes it when the provider is removed.
In `lib/main.dart` a `MultiProvider` above `MaterialApp` creates `SettingsModel`, `AuthModel` and `UsersModel(repo)..load()`.
It must sit above `MaterialApp` because every pushed route is a child of the `Navigator` inside `MaterialApp`, so a provider placed inside one screen is not visible from the next screen.

**10. watch, read and select** (fixed by the brief)
`context.watch<T>()` gets the model and rebuilds the widget when it notifies, `context.read<T>()` gets it once without listening, and `context.select` listens to only one value from it.
In `lib/features/users/users_screen.dart` `build` uses `context.watch<UsersModel>()`, `lib/features/auth/login_screen.dart` calls `context.read<AuthModel>().login(...)` in a callback, and `shop/lib/cart_badge.dart` uses `context.select<Cart, int>((cart) => cart.count)`.
`watch` belongs in `build` and `read` belongs in callbacks like `onPressed`, because a callback must not subscribe, and `select` compares the selected value so the badge does not rebuild when unrelated cart fields change.

**11. Repository pattern**
A repository is a class that hides where data comes from behind an interface, so the rest of the app asks for users and does not know about HTTP, JSON or files.
In `lib/features/users/user_repository.dart` `UserRepository` is an `abstract interface class` with `HttpUserRepository` as the real implementation, and `lib/main.dart` picks `FakeUserRepository` when `USE_FAKES` is true.
Because `UsersModel` receives the interface through its constructor, tests and demo mode swap the implementation without changing a single line of the model or the screens.

**12. HTTP requests with the http package**
The `http` package sends HTTP requests and returns a `Response` with a status code and a body string.
`lib/core/api/api_client.dart` builds URLs with `Uri.https(host, path)`, adds headers with the bearer token, and wraps every call in `.timeout(const Duration(seconds: 10))`.
The client is an injected `http.Client`, so tests pass a `MockClient`, and without a timeout a request on a bad network can wait for a very long time instead of showing the offline state.

**13. Typed errors with a sealed class**
A `sealed` class has a fixed list of subclasses known to the compiler, so a `switch` over it must handle every case.
`lib/core/api/api_exception.dart` defines `ApiException` with `NoConnectionException`, `ServerException`, `NotFoundException`, `UnauthorizedException` and `BadResponseException`, and `api_client.dart` maps `SocketException` and `TimeoutException` to `NoConnectionException`.
The UI never sees raw `SocketException` or `FormatException`, and if a new subclass is added the compiler shows every `switch` that does not handle it yet.

**14. JSON int vs double** (fixed by the brief)
`jsonDecode` turns `5` into a Dart `int` and `5.0` into a `double`, and both are subtypes of `num`.
In `lib/features/users/user.dart` `id` is read with `json['id'] as int`, and `Geo.fromJson` reads `lat` and `lng` with `double.parse(json['lat'] as String)` because this API sends coordinates as strings.
A cast like `json['price'] as double` crashes with "type 'int' is not a subtype of type 'double'" the first time the server sends `5` instead of `5.0`, so the safe pattern is `(json['price'] as num).toDouble()`.

**15. shared_preferences vs secure storage**
`shared_preferences` stores small, non-secret values as plain key-value pairs, and `flutter_secure_storage` stores secrets encrypted with the platform keystore.
`lib/features/settings/settings_model.dart` saves `darkMode` and `cityFilter` with `SharedPreferencesAsync`, and `lib/core/storage/secure_store.dart` keeps the auth token with `FlutterSecureStorage`.
The preferences file can be read on a rooted phone or from a backup, so a token there is a leak, while secure storage uses the Android Keystore or the iOS Keychain.

**16. Offline cache**
An offline cache is a local copy of the last good server response that the app shows when the network is not available.
`lib/features/users/users_cache.dart` writes the users list as JSON to `users.json` in the documents directory, and `HttpUserRepository.getAll()` falls back to it on `NoConnectionException` and returns `fromCache: true`.
The model passes `fromCache` to the screen, which shows `OfflineBanner` with Retry, so the user sees old data and knows it is old instead of seeing an empty list.

**17. Unit tests vs widget tests**
A unit test checks a function or a class with no UI, and a widget test builds widgets in a test environment and checks what is on the screen after taps and frames.
`test/features/users/user_repository_test.dart` uses `MockClient` to check that 404, 500, `SocketException` and a bad `lat` become the right `ApiException`, and `test/features/users/users_screen_test.dart` checks that the screen shows no connection and starts loading after Retry.
Widget tests run in a fake-async zone, so timers only move when you call `tester.pump()`, which is why awaiting a delayed future inside `testWidgets` can hang the test.

**18. Build modes: debug, profile, release**
Debug is JIT-compiled with hot reload and assertions, release is AOT-compiled native code without debugging tools, and profile is release with performance hooks for DevTools.
`lib/core/api/api_client.dart` logs requests only `if (kDebugMode)`, and `lib/features/settings/about_screen.dart` checks `kReleaseMode`.
`kDebugMode` is a compile-time constant, so in a release build the logging branch is removed completely, and performance must be measured in profile mode because a debug build is much slower.

**19. --dart-define and environments**
`--dart-define` passes a value into the build, and the code reads it as a compile-time constant with `String.fromEnvironment` or `bool.fromEnvironment`.
`lib/core/env.dart` is the only place that reads `API_HOST`, `USE_FAKES` and `ENV`, and `lib/main.dart` uses `Env.useFakes` to choose the fake or HTTP repository.
The value is baked in at build time, so it cannot be changed from a settings screen at runtime, and real secrets still do not belong in the binary because a release APK can be decompiled.

**20. Version number and release signing**
In `version: 1.0.1+2` the part before `+` is the version name for people and the number after it is the build number that the store requires to always go up.
`pubspec.yaml` holds `1.0.1+2`, and `android/app/build.gradle.kts` sets `applicationId = "kz.bakdaulet.users"`, reads the keystore settings from `key.properties` and signs the release build with `signingConfigs.getByName("release")`.
Android only installs an update if it is signed with the same key, so the keystore must never be committed and must be backed up, because losing it means you cannot update the app.

---

## Level 5 — Three stories

### 1. A bug in five beats — `setState() called after dispose()` from a stream

- **Symptom.** In the async-data practice (`students_async/`) a countdown screen used a
  manual `StreamSubscription`; when I left the screen before the countdown finished,
  the console printed `setState() called after dispose()`.
- **Wrong first guess.** _[TODO — my own words: what I suspected first. Do not fill in
  with a guess I did not actually make.]_
- **What actually found it.** The error appeared only when the screen was closed while
  the stream was still ticking — the subscription outlived the `State`, and every tick
  called `setState` on a widget that no longer existed.
- **The fix.** Cancel the subscription in `dispose()` (`_subscription.cancel()`); where
  possible use `StreamBuilder`, which owns the subscription and cancels it itself.
  For one-shot futures the same rule became "check `mounted` after every `await`".
- **The habit.** Every `listen`, controller or timer I create in `initState` gets its
  matching line in `dispose` written at the same moment — and in later practices I moved
  async work into a `ChangeNotifier`, so widgets do not hold async state at all
  (`users_api_practice14/lib/features/users/users_model.dart`).

### 2. A design decision — `ApiClient` takes an `http.Client` through its constructor

- **Decision.** `ApiClient(http.Client client, …)` in
  `users_api_practice14/lib/core/api/api_client.dart` receives the client instead of
  calling the top-level `http.get`; the production factory passes `http.Client()`.
- **Alternative.** Call `http.get(...)` directly inside the repository — fewer lines,
  one less constructor parameter.
- **What the alternative would have cost.** No way to substitute the network in tests:
  `test/features/users/user_repository_test.dart` uses `MockClient` to return a 404,
  a 500, a `SocketException` and a number where `lat` should be a string, and checks
  the mapped `ApiException` for each; with a hard-coded
  `http.get` these tests would hit the real server, be slow and flaky, and could not
  produce a 500 on demand. The same idea one layer up: `UsersModel` takes a
  `UserRepository` interface, so `FakeUserRepository` runs the whole app with
  `--dart-define=USE_FAKES=true`.

### 3. One thing I would do differently

> _[TODO after Lab 2 — must be an honest, specific regret from Lab 2 itself.]_
> Draft from the practices so far, to be confirmed or replaced:
> I would write the fake repository and the four UI states (loading / error / empty /
> data) first and build every screen against the fake; in the practices the real API
> came first, and the error and empty states were added afterwards.
