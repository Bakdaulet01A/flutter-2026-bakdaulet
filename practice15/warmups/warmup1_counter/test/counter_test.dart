import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:warmup1_counter/main.dart';

void main() {
  test('CounterModel increments and decrements', () {
    final model = CounterModel()..increment()..increment()..decrement();
    expect(model.count, 1);
  });

  testWidgets('both screens show the same count', (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CounterModel(),
      child: const CounterApp(),
    ));
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('Count: 1'), findsOneWidget);

    await tester.tap(find.text('Open second screen'));
    await tester.pumpAndSettle();
    expect(find.text('Same count: 1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('Same count: 0'), findsOneWidget);
  });
}
