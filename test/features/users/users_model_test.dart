import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/features/users/users_model.dart';

import '../../fakes/fake_user_repository.dart';

void main() {
  test('load success fills items and clears error', () async {
    final repo = FakeUserRepository();
    final model = UsersModel(repo);

    await model.load();

    expect(model.items.length, 2);
    expect(model.loading, false);
    expect(model.error, isNull);
  });

  test('load failure stores NoConnectionException', () async {
    final repo = FakeUserRepository(fail: true);
    final model = UsersModel(repo);

    await model.load();

    expect(model.loading, false);
    expect(model.error, isNotNull);
    expect(model.error.runtimeType.toString(), 'NoConnectionException');
  });
}
