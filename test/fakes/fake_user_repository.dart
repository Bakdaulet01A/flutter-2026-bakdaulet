import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/features/users/user.dart';
import 'package:users_api/features/users/user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  final bool fail;
  final Duration delay;

  @override
  Future<UsersResult> getAll() async {
    if (delay != Duration.zero) {
      await Future<void>.delayed(delay);
    }

    if (fail) {
      throw const NoConnectionException();
    }

    return (
      items: const [
        User(
          id: 1,
          name: 'Aida Nurlanova',
          username: 'aida',
          email: 'aida@example.com',
          phone: '+77001234567',
          website: 'example.com',
          address: Address(
            street: 'Abay',
            suite: '10',
            city: 'Almaty',
            zipcode: '050000',
            geo: Geo(lat: 43.238949, lng: 76.889709),
          ),
          company: (name: 'Alpha', catchPhrase: 'Simple fake data'),
        ),
        User(
          id: 2,
          name: 'Dias Seitkali',
          username: 'dias',
          email: 'dias@example.com',
          phone: '+77007654321',
          website: 'example.org',
          address: Address(
            street: 'Satpayev',
            suite: '20',
            city: 'Astana',
            zipcode: '010000',
            geo: Geo(lat: 51.169392, lng: 71.449074),
          ),
          company: (name: 'Beta', catchPhrase: 'Offline demo'),
        ),
      ],
      fromCache: false,
    );
  }

  @override
  Future<User> getById(int id) async {
    final result = await getAll();

    return result.items.firstWhere(
      (user) => user.id == id,
      orElse: () => throw const NotFoundException(),
    );
  }

  @override
  Future<User> create(User draft) async {
    if (fail) {
      throw const NoConnectionException();
    }

    return draft;
  }
}
