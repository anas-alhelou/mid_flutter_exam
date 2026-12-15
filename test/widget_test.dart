import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mid_flutter_exam/main.dart';

void main() {
  setUp(() {
    Get.reset();
  });

  testWidgets('Add and delete student test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('UCAS'), findsOneWidget);
    expect(find.text('6 student'), findsOneWidget);

    // Open Add Student dialog
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Add Student'), findsOneWidget);

    // Fill fields
    await tester.enterText(find.byType(TextField).at(0), 'Anas Ali');
    await tester.enterText(find.byType(TextField).at(1), '120202');
    await tester.enterText(find.byType(TextField).at(2), '95');

    // Submit Add inside dialog
    await tester.tap(find.text('Add').last);
    await tester.pumpAndSettle();

    expect(find.text('7 student'), findsOneWidget);
    expect(find.text('name: Anas Ali'), findsOneWidget);

    // Delete first student
    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pumpAndSettle();

    expect(find.text('6 student'), findsOneWidget);
  });
}
