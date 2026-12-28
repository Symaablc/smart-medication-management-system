import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_2/models/medication.dart';
import 'package:flutter_application_2/widgets/medication_card.dart';

void main() {
  const medication = Medication(
    id: '1',
    name: 'Test Medication',
    time: '08:00',
    compartment: 1,
  );

  Future<void> buildTestWidget(
    WidgetTester tester, {
    Medication item = medication,
    ValueChanged<bool?>? onChanged,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MedicationCard(
            medication: item,
            onChanged: onChanged ?? (_) {},
          ),
        ),
      ),
    );
  }

  group('Medication Card Widget Tests', () {
    testWidgets('Medication name is displayed', (tester) async {
      await buildTestWidget(tester);

      expect(find.text('Test Medication'), findsOneWidget);
    });

    testWidgets('Medication time is displayed', (tester) async {
      await buildTestWidget(tester);

      expect(find.textContaining('08:00'), findsOneWidget);
    });

    testWidgets('Compartment number is displayed', (tester) async {
      await buildTestWidget(tester);

      expect(find.textContaining('Hazne 1'), findsOneWidget);
    });

    testWidgets('Pending medication status is displayed', (tester) async {
      await buildTestWidget(tester);

      expect(find.text('Bekliyor'), findsOneWidget);
    });

    testWidgets('Taken medication status is displayed', (tester) async {
      await buildTestWidget(tester, item: medication.copyWith(isTaken: true));

      expect(find.text('Alındı'), findsOneWidget);
    });

    testWidgets('Checkbox is displayed', (tester) async {
      await buildTestWidget(tester);

      expect(find.byType(Checkbox), findsOneWidget);
    });

    testWidgets('Checkbox reflects medication status', (tester) async {
      await buildTestWidget(tester, item: medication.copyWith(isTaken: true));

      final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));

      expect(checkbox.value, isTrue);
    });

    testWidgets('Checkbox triggers onChanged callback', (tester) async {
      bool? receivedValue;

      await buildTestWidget(
        tester,
        onChanged: (value) {
          receivedValue = value;
        },
      );

      await tester.tap(find.byType(Checkbox));
      await tester.pump();

      expect(receivedValue, isTrue);
    });
  });
}
