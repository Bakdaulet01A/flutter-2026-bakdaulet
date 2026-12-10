## Level 5 — Stack trace and bad API data

A deliberate bug was planted in the fake JSON:

```json
"lat": -37.3159
```

The model expects:

```json
"lat": "-37.3159"
```

because `Geo.fromJson` expects `lat` to be a `String`.

The real stack trace was:

```text
ERROR: type 'double' is not a subtype of type 'String' in type cast
#0      new Geo.fromJson (package:users_api/features/users/user.dart:9:37)
#1      new Address.fromJson (package:users_api/features/users/user.dart:40:16)
#2      new User.fromJson (package:users_api/features/users/user.dart:90:24)
#3      BrokenUserRepository.getAll (file:///C:/Users/huawei/hello/users_api_practice13/test/features/users/trace_test.dart:36:23)
<asynchronous suspension>
#4      UsersModel.load (package:users_api/features/users/users_model.dart:23:22)
<asynchronous suspension>
#5      main.<anonymous closure> (file:///C:/Users/huawei/hello/users_api_practice13/test/features/users/trace_test.dart:64:9)
<asynchronous suspension>
#6      Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:253:15)
<asynchronous suspension>
#7      Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:11)
<asynchronous suspension>
#8      Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:9)
<asynchronous suspension>
```

### Trace annotation

**Error message**

```text
type 'double' is not a subtype of type 'String' in type cast
```

The API data contained a `double`, but the model contract expected a `String`.

**First useful frame**

```text
#0 new Geo.fromJson
(package:users_api/features/users/user.dart:9:37)
```

This is the first frame in our own application code where the bad value is read.

The exact location is:

```text
user.dart
line 9
column 37
```

**Path through the application**

```text
Geo.fromJson
↓
Address.fromJson
↓
User.fromJson
↓
BrokenUserRepository.getAll
↓
<asynchronous suspension>
↓
UsersModel.load
```

The `<asynchronous suspension>` line appears because execution crossed an `await` boundary before continuing in `UsersModel.load`.

**Bad data**

Field:

```text
address.geo.lat
```

User:

```text
Leanne Graham
id: 1
```

Bad value:

```text
-37.3159
```

Expected value:

```text
"-37.3159"
```

`#0 Geo.fromJson` was the right place to identify the crash because this is where the invalid value is converted to the expected Dart type.

However, it is the wrong place to fix the server contract problem. The model should stay strict. The repository is responsible for translating invalid external API data into an application-level exception.

The repository therefore maps the invalid field to:

```text
BadResponseException(
  'users: lat is not a String'
)
```

The UI then shows a generic error instead of crashing.

The same invalid JSON is reproduced in a unit test, and the repository-level test verifies the mapped `BadResponseException`.

All normal tests are green after the temporary trace reproduction is removed.