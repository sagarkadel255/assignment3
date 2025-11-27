import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:assignment3/app.dart';
import 'package:assignment3/screens/dashboard_screen.dart';
import 'package:assignment3/screens/simple_interest_screen.dart';
import 'package:assignment3/screens/arithmetic_screen.dart';
import 'package:assignment3/screens/palindrome_screen.dart';
import 'package:assignment3/screens/area_circle_screen.dart';

void main() {
  // Test that the app launches and DashboardScreen is displayed
  testWidgets('App launches and shows Dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Simple Interest'), findsOneWidget);
    expect(find.text('Arithmetic'), findsOneWidget);
    expect(find.text('Palindrome'), findsOneWidget);
    expect(find.text('Area of Circle'), findsOneWidget);
  });

  // Test navigation to Simple Interest screen
  testWidgets('Navigate to Simple Interest screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Simple Interest'));
    await tester.pumpAndSettle();

    expect(find.text('Enter Principal'), findsOneWidget);
    expect(find.text('Enter Rate'), findsOneWidget);
    expect(find.text('Enter Time'), findsOneWidget);
  });

  // Test Simple Interest calculation
  testWidgets('Simple Interest calculation works', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: SimpleInterestScreen()));

    await tester.enterText(find.byType(TextField).at(0), '1000');
    await tester.enterText(find.byType(TextField).at(1), '5');
    await tester.enterText(find.byType(TextField).at(2), '2');

    await tester.tap(find.text('Calculate'));
    await tester.pump();

    expect(find.text('Simple Interest = 100.0'), findsOneWidget);
  });

  // Test Arithmetic addition
  testWidgets('Arithmetic addition works', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: ArithmeticScreen()));

    await tester.enterText(find.byType(TextField).at(0), '10');
    await tester.enterText(find.byType(TextField).at(1), '5');

    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('Result = 15.0'), findsOneWidget);
  });

  // Test Palindrome check
  testWidgets('Palindrome check works', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: PalindromeScreen()));

    await tester.enterText(find.byType(TextField), 'madam');
    await tester.tap(find.text('Check'));
    await tester.pump();

    expect(find.text('madam is a Palindrome'), findsOneWidget);
  });

  // Test Area of Circle calculation
  testWidgets('Area of Circle calculation works', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: AreaCircleScreen()));

    await tester.enterText(find.byType(TextField), '7');
    await tester.tap(find.text('Calculate'));
    await tester.pump();

    // π * 7^2 ≈ 153.93804002589985
    expect(find.text('Area of Circle = 153.93804002589985'), findsOneWidget);
  });
}
