import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:users_api/core/api/api_client.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/core/storage/secure_store.dart';
import 'package:users_api/features/users/user_repository.dart';
import 'package:users_api/features/users/users_cache.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const secureStorageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );

  const secureStore = SecureStore();

  setUpAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorageChannel, (
          MethodCall methodCall,
        ) async {
          if (methodCall.method == 'read') {
            return null;
          }

          return null;
        });
  });

  tearDownAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorageChannel, null);
  });

  test('404 becomes NotFoundException', () async {
    final client = MockClient((request) async {
      return http.Response('{}', 404, request: request);
    });

    final api = ApiClient(client, secureStore);

    final repo = HttpUserRepository(api, UsersCache());

    expect(() => repo.getById(1), throwsA(isA<NotFoundException>()));
  });

  test('500 becomes ServerException', () async {
    final client = MockClient((request) async {
      return http.Response('{}', 500, request: request);
    });

    final api = ApiClient(client, secureStore);

    final repo = HttpUserRepository(api, UsersCache());

    expect(() => repo.getById(1), throwsA(isA<ServerException>()));
  });

  test('SocketException becomes NoConnectionException', () async {
    final client = MockClient((request) async {
      throw const SocketException('No internet');
    });

    final api = ApiClient(client, secureStore);

    final repo = HttpUserRepository(api, UsersCache());

    expect(() => repo.getById(1), throwsA(isA<NoConnectionException>()));
  });

  test('number lat becomes BadResponseException', () async {
    final client = MockClient((request) async {
      return http.Response(
        '''
{
  "id": 1,
  "name": "Leanne Graham",
  "username": "Bret",
  "email": "sincere@april.biz",
  "address": {
    "street": "Kulas Light",
    "suite": "Apt. 556",
    "city": "Gwenborough",
    "zipcode": "92998-3874",
    "geo": {
      "lat": -37.3159,
      "lng": "81.1496"
    }
  },
  "phone": "1-770-736-8031 x56442",
  "website": "hildegard.org",
  "company": {
    "name": "Romaguera-Crona",
    "catchPhrase": "Multi-layered client-server neural-net"
  }
}
''',
        200,
        headers: {'content-type': 'application/json'},
        request: request,
      );
    });

    final api = ApiClient(client, secureStore);

    final repo = HttpUserRepository(api, UsersCache());

    expect(() => repo.getById(1), throwsA(isA<BadResponseException>()));
  });
}
