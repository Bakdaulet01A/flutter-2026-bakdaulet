import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_cache.dart';

typedef UsersResult = ({List<User> items, bool fromCache});

abstract interface class UserRepository {
  Future<UsersResult> getAll();

  Future<User> getById(int id);

  Future<User> create(User draft);
}

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api, this._cache);

  final ApiClient _api;
  final UsersCache _cache;

  @override
  Future<UsersResult> getAll() async {
    final uri = Uri.https(_api.host, '/users');

    dynamic data;

    try {
      data = await _api.get(uri);
    } on NoConnectionException {
      final saved = await _cache.load();

      if (saved == null) {
        rethrow;
      }

      return (items: saved, fromCache: true);
    }

    try {
      final rawUsers = data as List<dynamic>;

      final users = rawUsers.map((item) {
        final json = item as Map<String, dynamic>;

        _validateLat(json, 'users');

        return User.fromJson(json);
      }).toList();

      await _cache.save(users);

      return (items: users, fromCache: false);
    } on BadResponseException {
      rethrow;
    } catch (error) {
      throw BadResponseException('users: $error');
    }
  }

  @override
  Future<User> getById(int id) async {
    final uri = Uri.https(_api.host, '/users/$id');

    final data = await _api.get(uri);

    try {
      final json = data as Map<String, dynamic>;

      _validateLat(json, 'users');

      return User.fromJson(json);
    } on BadResponseException {
      rethrow;
    } catch (error) {
      throw BadResponseException('users/$id: $error');
    }
  }

  @override
  Future<User> create(User draft) async {
    final uri = Uri.https(_api.host, '/users');

    final data = await _api.post(uri, body: draft.toJson());

    try {
      final json = data as Map<String, dynamic>;

      _validateLat(json, 'users');

      return User.fromJson(json);
    } on BadResponseException {
      rethrow;
    } catch (error) {
      throw BadResponseException('users/create: $error');
    }
  }

  void _validateLat(Map<String, dynamic> json, String source) {
    final address = json['address'];

    if (address is! Map<String, dynamic>) {
      return;
    }

    final geo = address['geo'];

    if (geo is! Map<String, dynamic>) {
      return;
    }

    final lat = geo['lat'];

    if (lat is! String) {
      throw BadResponseException('$source: lat is not a String');
    }
  }
}
