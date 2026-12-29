import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_2/screens/admin_screen.dart';
import 'package:flutter_application_2/services/medication_service.dart';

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
  });

  tearDown(() {
    clearMedications();
  });

  Future<void> buildAdminScreen(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1000, 1600);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AdminScreen()));

    await tester.pumpAndSettle();
  }

  Future<void> tapWidget(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder medicationTile(String name) {
    return find.ancestor(of: find.text(name), matching: find.byType(ListTile));
  }

  Finder medicationAction(String name, String tooltip) {
    return find.descendant(
      of: medicationTile(name),
      matching: find.byTooltip(tooltip),
    );
  }

  void expectMedicationCount(int count) {
    final summaryCard = find.ancestor(
      of: find.text('İlaçlar'),
      matching: find.byType(Card),
    );

    expect(
      find.descendant(of: summaryCard, matching: find.text('$count')),
      findsOneWidget,
    );
  }

  group('Admin Dashboard Tests', () {
    testWidgets('Deleting medication being edited resets form', (tester) async {
      await buildAdminScreen(tester);

      await tapWidget(tester, medicationAction('Test Medication A', 'Düzenle'));

      expect(find.text('İlacı Düzenle'), findsOneWidget);

      await tapWidget(tester, medicationAction('Test Medication A', 'Sil'));

      await tapWidget(tester, find.widgetWithText(FilledButton, 'Sil'));

      expect(find.text('Yeni İlaç Tanımla'), findsOneWidget);

      expect(find.text('İlaç Ekle'), findsOneWidget);

      expect(find.text('İlacı Düzenle'), findsNothing);

      final field = tester.widget<TextFormField>(find.byType(TextFormField));

      expect(field.controller!.text, isEmpty);

      expect(service.getDailyMedications().length, 1);
    });

    testWidgets('Empty medication list displays information message', (
      tester,
    ) async {
      clearMedications();

      await buildAdminScreen(tester);

      expect(find.text('Henüz ilaç eklenmedi.'), findsOneWidget);

      expectMedicationCount(0);

      expect(service.getDailyMedications(), isEmpty);
    });
    testWidgets('Admin dashboard opens correctly', (tester) async {
      await buildAdminScreen(tester);

      expect(find.text('Yönetici Paneli'), findsNWidgets(2));

      expect(find.text('Yeni İlaç Tanımla'), findsOneWidget);

      expect(find.text('Demo Kullanıcı'), findsOneWidget);
    });

    testWidgets('Existing medications are displayed', (tester) async {
      await buildAdminScreen(tester);

      expect(find.text('Test Medication A'), findsOneWidget);

      expect(find.text('Test Medication B'), findsOneWidget);
    });

    testWidgets('New medication can be added', (tester) async {
      await buildAdminScreen(tester);

      await tester.enterText(find.byType(TextFormField), 'New Medication');

      await tapWidget(tester, find.text('İlaç Ekle'));

      final medications = service.getDailyMedications();

      expect(medications.length, 3);

      expect(medications.any((item) => item.name == 'New Medication'), isTrue);

      expect(find.text('New Medication'), findsOneWidget);
    });

    testWidgets('Empty medication name is rejected', (tester) async {
      await buildAdminScreen(tester);

      await tapWidget(tester, find.text('İlaç Ekle'));

      expect(find.text('İlaç adı boş bırakılamaz.'), findsOneWidget);

      expect(service.getDailyMedications().length, 2);
    });

    testWidgets('Medication time can be selected and saved', (tester) async {
      await buildAdminScreen(tester);

      await tapWidget(tester, find.text('İlaç Saati: 08:00'));

      expect(find.byType(TimePickerDialog), findsOneWidget);

      // Switch to keyboard input mode.
      await tester.tap(find.byIcon(Icons.keyboard_outlined));

      await tester.pumpAndSettle();

      final fields = find.descendant(
        of: find.byType(TimePickerDialog),
        matching: find.byType(TextField),
      );

      await tester.enterText(fields.at(0), '10');
      await tester.enterText(fields.at(1), '30');

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.text('İlaç Saati: 10:30'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'Timed Medication');

      await tapWidget(tester, find.text('İlaç Ekle'));

      final medication = service.getDailyMedications().firstWhere(
        (item) => item.name == 'Timed Medication',
      );

      expect(medication.time, '10:30');
    });

    testWidgets('Medication compartment can be selected', (tester) async {
      await buildAdminScreen(tester);

      await tester.enterText(
        find.byType(TextFormField),
        'Compartment Medication',
      );

      final chip = find.widgetWithText(ChoiceChip, 'Hazne 3');

      await tapWidget(tester, chip);

      expect(tester.widget<ChoiceChip>(chip).selected, isTrue);

      await tapWidget(tester, find.text('İlaç Ekle'));

      final medication = service.getDailyMedications().firstWhere(
        (item) => item.name == 'Compartment Medication',
      );

      expect(medication.compartment, 3);
    });

    testWidgets('Existing medication can be edited', (tester) async {
      await buildAdminScreen(tester);

      final original = service.getDailyMedications().first;

      await tapWidget(tester, medicationAction('Test Medication A', 'Düzenle'));

      expect(find.text('İlacı Düzenle'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'Updated Medication');

      await tapWidget(tester, find.text('Değişiklikleri Kaydet'));

      final updated = service.getDailyMedications().firstWhere(
        (item) => item.id == original.id,
      );

      expect(updated.name, 'Updated Medication');

      expect(service.getDailyMedications().length, 2);

      expect(find.text('Updated Medication'), findsOneWidget);
    });

    testWidgets('Medication can be deleted after confirmation', (tester) async {
      await buildAdminScreen(tester);

      await tapWidget(tester, medicationAction('Test Medication A', 'Sil'));

      expect(find.byType(AlertDialog), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Sil'));

      await tester.pumpAndSettle();

      expect(service.getDailyMedications().length, 1);

      expect(find.text('Test Medication A'), findsNothing);
    });

    testWidgets('Medication deletion can be cancelled', (tester) async {
      await buildAdminScreen(tester);

      await tapWidget(tester, medicationAction('Test Medication A', 'Sil'));

      await tester.tap(find.widgetWithText(TextButton, 'İptal'));

      await tester.pumpAndSettle();

      expect(service.getDailyMedications().length, 2);

      expect(find.text('Test Medication A'), findsOneWidget);
    });

    testWidgets('Medication counter updates dynamically', (tester) async {
      await buildAdminScreen(tester);

      expectMedicationCount(2);

      service.addMedication(
        name: 'Additional Medication',
        time: '18:00',
        compartment: 3,
      );

      await tester.pumpAndSettle();

      expectMedicationCount(3);

      final medication = service.getDailyMedications().firstWhere(
        (item) => item.name == 'Additional Medication',
      );

      service.deleteMedication(medication.id);

      await tester.pumpAndSettle();

      expectMedicationCount(2);
    });
  });
}
