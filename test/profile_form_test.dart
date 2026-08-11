import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ai_workflow/profile_form.dart';

void main() {
  Widget createTestWidget() {
    return const MaterialApp(
      home: Scaffold(
        body: ProfileForm(),
      ),
    );
  }

  testWidgets('ProfileForm has all fields and save button', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());

    expect(find.text('Profile Settings'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Name'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Email'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'Bio'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Save Profile'), findsOneWidget);
  });

  testWidgets('Validation shows errors for empty fields', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());

    await tester.tap(find.widgetWithText(ElevatedButton, 'Save Profile'));
    await tester.pump();

    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter a short bio'), findsOneWidget);
  });

  testWidgets('Validation shows error for invalid email', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());

    await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'invalid-email');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Save Profile'));
    await tester.pump();

    expect(find.text('Please enter a valid email address'), findsOneWidget);
  });

  testWidgets('Validation shows error for bio exceeding 160 characters', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());

    final longBio = 'a' * 161;
    // We need to bypass the maxLength of the controller if we want to test the validator logic,
    // but TextFormField with maxLength usually prevents typing more. 
    // However, the validator should still catch it if it somehow gets there.
    await tester.enterText(find.widgetWithText(TextFormField, 'Bio'), longBio);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Save Profile'));
    await tester.pump();

    // Since maxLength is set, enterText might truncate it. 
    // Let's check if the validator works if we provide a long string.
    expect(find.text('Bio must be under 160 characters'), findsOneWidget);
  });

  testWidgets('Form shows loading state during submission', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());

    await tester.enterText(find.widgetWithText(TextFormField, 'Name'), 'John Doe');
    await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'john@example.com');
    await tester.enterText(find.widgetWithText(TextFormField, 'Bio'), 'A short bio.');

    await tester.tap(find.widgetWithText(ElevatedButton, 'Save Profile'));
    // Start the animation but don't finish the Future
    await tester.pump(const Duration(milliseconds: 100));

    // Check for loading indicator
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Save Profile'), findsNothing);

    // Check that fields are disabled
    final nameField = tester.widget<TextFormField>(find.widgetWithText(TextFormField, 'Name'));
    expect(nameField.enabled, isFalse);

    // Wait for the simulation to finish
    await tester.pumpAndSettle();

    expect(find.text('Profile settings saved successfully!'), findsOneWidget);
    expect(find.text('Save Profile'), findsOneWidget);
  });
}
