import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tius_app/main.dart';

void main() {
  testWidgets('Login screen validates empty fields', (WidgetTester tester) async {
    await tester.pumpWidget(const TiuStudentHub());

    expect(find.text('TIU'), findsOneWidget);
    expect(find.text('LOGIN'), findsOneWidget);

    await tester.ensureVisible(find.text('LOGIN'));
    await tester.tap(find.text('LOGIN'));
    await tester.pump();

    expect(find.text('Please enter your university ID'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
  });

  testWidgets('Student login opens student dashboard and screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TiuStudentHub());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '202400123');
    await tester.enterText(fields.at(1), 'student123');
    await tester.ensureVisible(find.text('LOGIN'));
    await tester.tap(find.text('LOGIN'));
    await tester.pumpAndSettle();

    expect(find.text('TIU Student Portal'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Exams'), 200);
    await tester.tap(find.text('Exams'));
    await tester.pumpAndSettle();
    expect(find.text('My Exams'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Academic Information'), 200);
    await tester.tap(find.text('Academic Information'));
    await tester.pumpAndSettle();
    expect(find.text('Semester GPA'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Logout'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets('Teacher login opens teacher dashboard and screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TiuStudentHub());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '100100');
    await tester.enterText(fields.at(1), 'teacher123');
    await tester.ensureVisible(find.text('LOGIN'));
    await tester.tap(find.text('LOGIN'));
    await tester.pumpAndSettle();

    expect(find.text('TIU Teacher Portal'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Manage Grades'), 200);
    await tester.tap(find.text('Manage Grades'));
    await tester.pumpAndSettle();
    expect(find.text('Calculate & Save Grade'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Attendance'), 200);
    await tester.tap(find.text('Attendance'));
    await tester.pumpAndSettle();
    expect(find.text('Save Attendance'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Announcements'), 200);
    await tester.tap(find.text('Announcements'));
    await tester.pumpAndSettle();
    expect(find.text('New Announcement'), findsOneWidget);
  });
}
