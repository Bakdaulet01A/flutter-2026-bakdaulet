# Practice 11 Notes

## Level 1 — Postman

GET /users returns 10 users.

Top-level user fields:

| Field | JSON type | Dart type | Nullable? |
|---|---|---|---|
| id | number | int | No |
| name | string | String | No |
| username | string | String | No |
| email | string | String | No |
| address | object | Address | No |
| phone | string | String | No |
| website | string | String? | Yes |
| company | object | record | No |

Address:

| Field | JSON type | Dart type | Nullable? |
|---|---|---|---|
| street | string | String | No |
| suite | string | String | No |
| city | string | String | No |
| zipcode | string | String | No |
| geo | object | Geo | No |

Geo:

| Field | JSON type | Dart type | Nullable? |
|---|---|---|---|
| lat | string | double | No |
| lng | string | double | No |

Company:

| Field | JSON type | Dart type | Nullable? |
|---|---|---|---|
| name | string | String | No |
| catchPhrase | string | String | No |
| bs | string | String | No |

address and company are nested objects.
address.geo is nested twice.

GET /users/999:
Status: 404
Body: {}

POST /users:
Status: 201
The server adds an id to the object. The created user receives id 11.

GET /users?id=3:
The response is a list containing one user, not a single object.

## Level 2 — JSON

The API sends lat and lng as strings, so the model uses double.parse.

Changing lat parsing to:

json['lat'] as double

causes a type error because the JSON value is a String.

website is treated as nullable with String?.

## Level 3 — Repository

All HTTP work is kept inside ApiClient and UserRepository.

SocketException and TimeoutException are converted to NoConnectionException.

401 -> UnauthorizedException
404 -> NotFoundException
5xx -> ServerException

The timeout is 10 seconds.

## Level 4 — Provider chain

The application chain is:

ApiClient -> UserRepository -> UsersModel -> UsersScreen

UsersModel owns:
- loading
- error
- items

The screen does not work directly with http.

## Level 5 — Network tests

Airplane mode timing:
less than 1 second

Dead Wi-Fi / timeout timing:
about 10 seconds


# Practice 12 Notes

## Level 1 — Package verdicts

1. shared_preferences — verified publisher flutter.dev, version 2.5.6, supports Android/iOS/Linux/macOS/Web/Windows, actively maintained, BSD-3-Clause style Flutter package for simple key-value settings. :chatgpt-content-reference{index="0"}

2. flutter_secure_storage — publisher steenbakker.dev, version 11.2.0, supports Android/iOS/Linux/macOS/Web/Windows, actively maintained, BSD-3-Clause, used for encrypted sensitive data such as tokens. :chatgpt-content-reference{index="1"}

3. path_provider — verified publisher flutter.dev, version 2.1.6, supports Android/iOS/Linux/macOS/Windows, BSD-3-Clause, used to get safe application directories such as Documents. :chatgpt-content-reference{index="2"}

4. image_picker — verified publisher flutter.dev, version 1.2.4, 160 pub points, supports Android/iOS/Linux/macOS/Web/Windows, Apache-2.0/BSD-3-Clause, used for gallery and camera images. :chatgpt-content-reference{index="3"}

5. permission_handler — publisher baseflow.com, version 13.0.2, 160 pub points, supports Android/iOS/Web/Windows, MIT licence, used to request and inspect runtime permissions. :chatgpt-content-reference{index="4"}

6. url_launcher — verified publisher flutter.dev, version 6.3.3, supports Android/iOS/Linux/macOS/Web/Windows, BSD-3-Clause, used for https, mailto and tel links. :chatgpt-content-reference{index="5"}

## Caret and pubspec.lock

^1.2.0 accepts versions >=1.2.0 and <2.0.0.

It accepts:
- 1.2.0
- 1.5.0
- 1.9.9

It refuses:
- 1.1.9
- 2.0.0
- 2.1.0

pubspec.lock is committed for an application so that everyone builds with the same exact resolved package versions.