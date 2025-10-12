import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:flood_advisory_system/main.dart';
import 'package:flood_advisory_system/providers/auth_provider.dart';
import 'package:flood_advisory_system/providers/flood_advisory_provider.dart';

void main() {
  testWidgets('App starts with splash screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FloodAdvisoryApp());

    // Verify that splash screen is displayed
    expect(find.text('Flood Advisory System'), findsOneWidget);
    expect(find.text('Adamson University'), findsOneWidget);
  });

  testWidgets('Login screen displays correctly', (WidgetTester tester) async {
    // Build our app with providers
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => FloodAdvisoryProvider()),
        ],
        child: MaterialApp(
          home: const FloodAdvisoryApp(),
        ),
      ),
    );

    // Wait for splash screen to complete
    await tester.pumpAndSettle();

    // Verify login screen elements
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
