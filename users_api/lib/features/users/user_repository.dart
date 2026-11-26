import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';

class UserRepository {
  UserRepository(this._api);

  final ApiClient _api;

  Future<List<User>> getAll() async {
    final uri = Uri.https(_api.host, '/users');

    try {
      final data = await _api.get(uri);

      return (data as List<dynamic>)
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList();
    } on ApiException {
      rethrow;
    } catch (error) {
      throw BadResponseException('users: $error');
    }
  }

  Future<User> getById(int id) async {
    final uri = Uri.https(_api.host, '/users/$id');

    try {
      final data = await _api.get(uri);

      return User.fromJson(data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (error) {
      throw BadResponseException('users/$id: $error');
    }
  }

  Future<User> create(User draft) async {
    final uri = Uri.https(_api.host, '/users');

    try {
      final data = await _api.post(uri, body: draft.toJson());

      return User.fromJson(data as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (error) {
      throw BadResponseException('users/create: $error');
    }
  }
}
