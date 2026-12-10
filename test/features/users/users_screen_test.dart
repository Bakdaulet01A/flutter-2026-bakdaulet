import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:users_api/features/settings/settings_model.dart';
import 'package:users_api/features/users/users_model.dart';
import 'package:users_api/features/users/users_screen.dart';

import '../../fakes/fake_user_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('shows no connection and starts loading after Retry', (
    tester,
  ) async {
    final prefs = SharedPreferencesAsync();

    final model = UsersModel(
      FakeUserRepository(fail: true, delay: const Duration(seconds: 1)),
    );

    final firstLoad = model.load();

    await tester.pump(const Duration(seconds: 1));

    await firstLoad;

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: model),
          ChangeNotifierProvider(
            create: (_) => SettingsModel(prefs, dark: false, city: null),
          ),
        ],
        child: const MaterialApp(home: UsersScreen()),
      ),
    );

    await tester.pump();

    expect(find.text('No connection · Retry'), findsOneWidget);

    await tester.tap(find.text('No connection · Retry'));

    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));

    await tester.pump();

    expect(find.text('No connection · Retry'), findsOneWidget);
  });
}
