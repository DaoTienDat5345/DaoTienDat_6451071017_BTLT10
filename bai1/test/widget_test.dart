import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bai1/data/models/user_model.dart';
import 'package:bai1/screens/users/user_screen.dart';

void main() {
  testWidgets('shows loading then user list', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: UserScreen(
          loadUsers: _fakeLoadUsers,
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 20));
    await tester.pumpAndSettle();

    expect(find.text('Leanne Graham'), findsOneWidget);
    expect(find.text('leanne@example.com'), findsOneWidget);
  });
}

Future<List<UserModel>> _fakeLoadUsers() async {
  await Future<void>.delayed(const Duration(milliseconds: 10));

  return [
    UserModel(
      id: '1',
      name: 'Leanne Graham',
      email: 'leanne@example.com',
      createdAt: '2026-01-25T20:44:29.482Z',
    ),
  ];
}

