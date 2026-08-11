import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo/main.dart';

void main() {
  testWidgets('Todo list smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Todo list'), findsOneWidget);
    expect(find.text('Задача 1'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
