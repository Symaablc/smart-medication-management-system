import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_2/main.dart';
import 'package:flutter_application_2/main.dart' as app;
import 'package:flutter_application_2/screens/login_screen.dart';
import 'package:flutter_application_2/screens/user_screen.dart';
import 'package:flutter_application_2/screens/admin_screen.dart';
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
  });

  tearDown(() {
    clearMedications();
  });

  Future<void> buildApp(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1000, 1600);

    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
  }

  Future<void> tapWidget(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> openAdmin(WidgetTester tester) async {
    await tapWidget(tester, find.text('Yönetici Girişi'));
  }

  Future<void> openUser(WidgetTester tester) async {
    await tapWidget(tester, find.text('Kullanıcı Girişi'));
  }

  Future<void> logout(WidgetTester tester) async {
    await tapWidget(tester, find.byTooltip('Çıkış Yap'));

    expect(find.byType(LoginScreen), findsOneWidget);
  }

  Finder medicationAction(String name, String tooltip) {
    final tile = find.ancestor(
      of: find.text(name),
      matching: find.byType(ListTile),
    );

    return find.descendant(of: tile, matching: find.byTooltip(tooltip));
  }

  group('Application Flow Tests', () {
    testWidgets('Application entry point starts correctly', (tester) async {
      app.main();

      await tester.pumpAndSettle();

      expect(find.byType(MyApp), findsOneWidget);

      expect(find.byType(LoginScreen), findsOneWidget);

      expect(find.text('Kullanıcı Girişi'), findsOneWidget);

      expect(find.text('Yönetici Girişi'), findsOneWidget);
    });
    testWidgets('Application starts with login screen', (tester) async {
      await buildApp(tester);

      expect(find.byType(LoginScreen), findsOneWidget);

      expect(find.text('Akıllı İlaç Takip Sistemi'), findsOneWidget);

      expect(find.text('Kullanıcı Girişi'), findsOneWidget);

      expect(find.text('Yönetici Girişi'), findsOneWidget);
    });

    testWidgets('User login navigates to user dashboard', (tester) async {
      await buildApp(tester);

      await openUser(tester);

      expect(find.byType(UserScreen), findsOneWidget);

      expect(find.text('Smart Medication'), findsOneWidget);

      expect(find.byType(MedicationCard), findsNWidgets(2));
    });

    testWidgets('Admin login navigates to admin dashboard', (tester) async {
      await buildApp(tester);

      await openAdmin(tester);

      expect(find.byType(AdminScreen), findsOneWidget);

      expect(find.text('Yeni İlaç Tanımla'), findsOneWidget);
    });

    testWidgets('Medication added by admin appears in user dashboard', (
      tester,
    ) async {
      await buildApp(tester);

      await openAdmin(tester);

      await tester.enterText(
        find.byType(TextFormField),
        'Integration Medication',
      );

      await tapWidget(tester, find.text('İlaç Ekle'));

      await logout(tester);
      await openUser(tester);

      expect(find.text('Integration Medication'), findsOneWidget);

      expect(find.byType(MedicationCard), findsNWidgets(3));
    });

    testWidgets('Medication edited by admin is updated for user', (
      tester,
    ) async {
      await buildApp(tester);

      await openAdmin(tester);

      await tapWidget(tester, medicationAction('Test Medication A', 'Düzenle'));

      await tester.enterText(
        find.byType(TextFormField),
        'Updated Integration Medication',
      );

      await tapWidget(tester, find.text('Değişiklikleri Kaydet'));

      await logout(tester);
      await openUser(tester);

      expect(find.text('Updated Integration Medication'), findsOneWidget);

      expect(find.text('Test Medication A'), findsNothing);

      expect(find.byType(MedicationCard), findsNWidgets(2));
    });

    testWidgets('Medication deleted by admin disappears for user', (
      tester,
    ) async {
      await buildApp(tester);

      await openAdmin(tester);

      await tapWidget(tester, medicationAction('Test Medication A', 'Sil'));

      await tapWidget(tester, find.widgetWithText(FilledButton, 'Sil'));

      await logout(tester);
      await openUser(tester);

      expect(find.text('Test Medication A'), findsNothing);

      expect(find.text('Test Medication B'), findsOneWidget);

      expect(find.byType(MedicationCard), findsOneWidget);
    });

    testWidgets('User medication status remains consistent across screens', (
      tester,
    ) async {
      await buildApp(tester);

      await openUser(tester);

      final firstCard = find.byType(MedicationCard).first;

      final checkbox = find.descendant(
        of: firstCard,
        matching: find.byType(Checkbox),
      );

      await tapWidget(tester, checkbox);

      expect(service.getDailyMedications().first.isTaken, isTrue);

      expect(find.text('50%'), findsOneWidget);

      await logout(tester);
      await openAdmin(tester);

      expect(service.getDailyMedications().first.isTaken, isTrue);

      await logout(tester);
      await openUser(tester);

      expect(find.text('50%'), findsOneWidget);

      final updatedCheckbox = find.descendant(
        of: find.byType(MedicationCard).first,
        matching: find.byType(Checkbox),
      );

      expect(tester.widget<Checkbox>(updatedCheckbox).value, isTrue);
    });

    testWidgets('Medication data is preserved during navigation', (
      tester,
    ) async {
      await buildApp(tester);

      await openAdmin(tester);

      await tester.enterText(
        find.byType(TextFormField),
        'Persistent Session Medication',
      );

      await tapWidget(tester, find.text('İlaç Ekle'));

      await logout(tester);
      await openUser(tester);

      expect(find.text('Persistent Session Medication'), findsOneWidget);

      await logout(tester);
      await openAdmin(tester);

      expect(find.text('Persistent Session Medication'), findsOneWidget);

      expect(service.getDailyMedications().length, 3);
    });
  });
}
