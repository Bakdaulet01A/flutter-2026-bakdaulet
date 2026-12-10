import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:warmup2_list/items_model.dart';
import 'package:warmup2_list/items_repository.dart';
import 'package:warmup2_list/main.dart';

void main() {
  FakeItemsRepository repo({bool fail = false, List<String>? items}) =>
      FakeItemsRepository(
        shouldFail: fail,
        items: items ?? const ['A', 'B'],
        delay: Duration.zero,
      );

  test('data, empty and error states', () async {
    final ok = ItemsModel(repo());
    await ok.load();
    expect(ok.state, isA<ItemsData>());

    final empty = ItemsModel(repo(items: []));
    await empty.load();
    expect(empty.state, isA<ItemsEmpty>());

    final bad = ItemsModel(repo(fail: true));
    await bad.load();
    expect(bad.state, isA<ItemsError>());
  });

  testWidgets('empty toggle shows the empty state and back', (tester) async {
    final r = repo();
    final model = ItemsModel(r);
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: model,
      child: MaterialApp(home: ItemsScreen(repository: r)),
    ));
    model.load();
    await tester.pumpAndSettle();
    expect(find.text('A'), findsOneWidget);

    await tester.tap(find.byTooltip('Toggle empty list'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing here yet'), findsOneWidget);

    await tester.tap(find.byTooltip('Toggle empty list'));
    await tester.pumpAndSettle();
    expect(find.text('Apples'), findsOneWidget);
  });

  testWidgets('Retry recovers from an error', (tester) async {
    final r = repo(fail: true);
    final model = ItemsModel(r);
    await tester.pumpWidget(ChangeNotifierProvider.value(
      value: model,
      child: const MaterialApp(home: ItemsScreen()),
    ));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Not awaited: inside testWidgets timers only advance on pump().
    model.load();
    await tester.pumpAndSettle();
    expect(find.text('Retry'), findsOneWidget);

    r.shouldFail = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('A'), findsOneWidget);
  });
}
