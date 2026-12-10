import 'user.dart';
import 'user_repository.dart';

class FakeUserRepository implements UserRepository {
  @override
  Future<UsersResult> getAll() async {
    final users = [
      User.fromJson({
        'id': 1,
        'name': 'Fake User One',
        'username': 'fake1',
        'email': 'fake1@example.com',
        'phone': '111111111',
        'website': 'example.com',
        'address': {
          'street': 'Fake Street',
          'suite': 'Apt 1',
          'city': 'Almaty',
          'zipcode': '050000',
          'geo': {'lat': '43.238949', 'lng': '76.889709'},
        },
        'company': {
          'name': 'Fake Company',
          'catchPhrase': 'Fake catch phrase',
          'bs': 'fake',
        },
      }),
      User.fromJson({
        'id': 2,
        'name': 'Fake User Two',
        'username': 'fake2',
        'email': 'fake2@example.com',
        'phone': '222222222',
        'website': 'example.org',
        'address': {
          'street': 'Demo Street',
          'suite': 'Apt 2',
          'city': 'Astana',
          'zipcode': '010000',
          'geo': {'lat': '51.169392', 'lng': '71.449074'},
        },
        'company': {
          'name': 'Demo Company',
          'catchPhrase': 'Demo catch phrase',
          'bs': 'demo',
        },
      }),
    ];

    return (items: users, fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    final result = await getAll();

    return result.items.firstWhere((user) => user.id == id);
  }

  @override
  Future<User> create(User draft) async {
    return draft;
  }
}
