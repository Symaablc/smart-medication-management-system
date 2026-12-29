import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_2/screens/user_screen.dart';
import 'package:flutter_application_2/services/medication_service.dart';
import 'package:flutter_application_2/widgets/medication_card.dart';

void main() {
  late MedicationService service;

  void clearMedications() {
    for (final medication in service.getDailyMedications()) {
      service.deleteMedication(medication.id);
    }
  }

  setUp(() {
    service = MedicationService();

    clearMedications();

    service.addMedication(
      name: 'Test Medication A',
      time: '08:00',
      compartment: 1,
    );

    service.addMedication(
      name: 'Test Medication B',
      time: '12:00',
      compartment: 2,
    );

    service.addMedication(
      name: 'Test Medication C',
      time: '18:00',
      compartment: 3,
    );

    service.addMedication(
      name: 'Test Medication D',
      time: '21:00',
      compartment: 4,
    );

    final firstMedication = service.getDailyMedications().first;

    service.updateMedicationStatus(firstMedication.id, true);
  });

  tearDown(() {
    clearMedications();
  });

  Future<void> buildUserScreen(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1000, 1600);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: UserScreen()));

    await tester.pumpAndSettle();
  }

  Finder summaryCard(String title) {
    return find
        .ancestor(of: find.text(title), matching: find.byType(Card))
        .first;
  }

  void expectSummary(String title, String value) {
    expect(
      find.descendant(of: summaryCard(title), matching: find.text(value)),
      findsOneWidget,
    );
  }

  group('User Dashboard Tests', () {
    testWidgets('User dashboard opens correctly', (tester) async {
      await buildUserScreen(tester);

      expect(find.text('Smart Medication'), findsOneWidget);

      expect(find.text('İlaç Takibim'), findsOneWidget);
    });

    testWidgets('Four medication cards are displayed', (tester) async {
      await buildUserScreen(tester);

      expect(find.byType(MedicationCard), findsNWidgets(4));
    });

    testWidgets('Total medication count is correct', (tester) async {
      await buildUserScreen(tester);

      expectSummary('Planlanan', '4');
    });

    testWidgets('Taken medication count is correct', (tester) async {
      await buildUserScreen(tester);

      expectSummary('Alındı', '1');
    });

    testWidgets('Pending medication count is correct', (tester) async {
      await buildUserScreen(tester);

      expectSummary('Bekleyen', '3');
    });

    testWidgets('Initial progress is 25 percent', (tester) async {
      await buildUserScreen(tester);

      expect(find.text('25%'), findsOneWidget);

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );

      expect(indicator.value, 0.25);
    });

    testWidgets('Checkbox updates counts and progress', (tester) async {
      await buildUserScreen(tester);

      final secondCard = find.byType(MedicationCard).at(1);

      final checkbox = find.descendant(
        of: secondCard,
        matching: find.byType(Checkbox),
      );

      await tester.ensureVisible(checkbox);
      await tester.tap(checkbox);
      await tester.pumpAndSettle();

      expectSummary('Planlanan', '4');
      expectSummary('Alındı', '2');
      expectSummary('Bekleyen', '2');

      expect(find.text('50%'), findsOneWidget);

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );

      expect(indicator.value, 0.5);
    });

    testWidgets('Four device compartments are displayed', (tester) async {
      await buildUserScreen(tester);

      final deviceTitle = find.text('Akıllı İlaç Kutusu');

      await tester.scrollUntilVisible(
        deviceTitle,
        200,
        scrollable: find.byType(Scrollable).first,
      );

      await tester.pumpAndSettle();

      final deviceCard = find.ancestor(
        of: deviceTitle,
        matching: find.byType(Card),
      );

      for (int i = 1; i <= 4; i++) {
        expect(
          find.descendant(of: deviceCard, matching: find.text('Hazne $i')),
          findsOneWidget,
        );
      }
    });

    testWidgets('Dashboard updates when medication is added', (tester) async {
      await buildUserScreen(tester);

      service.addMedication(
        name: 'New Medication',
        time: '23:00',
        compartment: 1,
      );

      await tester.pumpAndSettle();

      expectSummary('Planlanan', '5');
      expectSummary('Alındı', '1');
      expectSummary('Bekleyen', '4');

      expect(find.text('20%'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('New Medication'),
        200,
        scrollable: find.byType(Scrollable).first,
      );

      expect(find.text('New Medication'), findsOneWidget);
    });

    testWidgets('Empty medication list is handled correctly', (tester) async {
      clearMedications();

      await buildUserScreen(tester);

      expect(find.byType(MedicationCard), findsNothing);

      expectSummary('Planlanan', '0');
      expectSummary('Alındı', '0');
      expectSummary('Bekleyen', '0');

      expect(find.text('0%'), findsOneWidget);

      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );

      expect(indicator.value, 0.0);
    });
  });
}
