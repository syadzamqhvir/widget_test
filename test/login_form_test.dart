import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget_test/widgets/login_form.dart'; // ganti "widget_test" sesuai nama project kamu

void main() {
  testWidgets('Login form has email & password fields and login button',
      (WidgetTester tester) async {
    // build widget login form di dalam MaterialApp
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoginForm(),
        ),
      ),
    );

    // cek apakah ada email field
    expect(find.byKey(const Key('emailField')), findsOneWidget);

    // cek apakah ada password field
    expect(find.byKey(const Key('passwordField')), findsOneWidget);

    // cek apakah ada tombol login
    expect(find.byKey(const Key('loginButton')), findsOneWidget);

    // isi email dan password
    await tester.enterText(find.byKey(const Key('emailField')), 'test@example.com');
    await tester.enterText(find.byKey(const Key('passwordField')), '12345');

    // pastikan teks keisi
    expect(find.text('test@example.com'), findsOneWidget);
    expect(find.text('12345'), findsOneWidget);
  });
}
