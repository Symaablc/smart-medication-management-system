import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_2/services/medication_service.dart';

void main() {
  late MedicationService service;

  setUp(() {
    service = MedicationService();

    // Her testten önce mevcut verileri temizle.
    for (final medication in service.getDailyMedications()) {
      service.deleteMedication(medication.id);
    }
  });

  tearDown(() {
    // Testten sonra eklenen verileri temizle.
    for (final medication in service.getDailyMedications()) {
      service.deleteMedication(medication.id);
    }
  });

  group('Medication Service Tests', () {
    test('Singleton returns the same instance', () {
      expect(identical(service, MedicationService()), isTrue);
    });

    test('Medication can be added', () {
      service.addMedication(
        name: 'Test Medication',
        time: '08:00',
        compartment: 1,
      );

      final medications = service.getDailyMedications();

      expect(medications.length, 1);
      expect(medications.first.name, 'Test Medication');
    });

    test('Medication can be deleted', () {
      service.addMedication(
        name: 'Test Medication',
        time: '08:00',
        compartment: 1,
      );

      final medication = service.getDailyMedications().first;

      service.deleteMedication(medication.id);

      expect(service.getDailyMedications(), isEmpty);
    });

    test('Medication can be updated', () {
      service.addMedication(
        name: 'Old Medication',
        time: '08:00',
        compartment: 1,
      );

      final medication = service.getDailyMedications().first;

      service.updateMedication(
        medication.copyWith(
          name: 'Updated Medication',
          time: '14:30',
          compartment: 3,
        ),
      );

      final updated = service.getDailyMedications().first;

      expect(updated.name, 'Updated Medication');
      expect(updated.time, '14:30');
      expect(updated.compartment, 3);
    });

    test('Medication status can be updated', () {
      service.addMedication(
        name: 'Test Medication',
        time: '08:00',
        compartment: 1,
      );

      final medication = service.getDailyMedications().first;

      service.updateMedicationStatus(medication.id, true);

      expect(service.getDailyMedications().first.isTaken, isTrue);
    });

    test('Medications are sorted by time', () {
      service.addMedication(
        name: 'Evening Medication',
        time: '20:00',
        compartment: 2,
      );

      service.addMedication(
        name: 'Morning Medication',
        time: '08:00',
        compartment: 1,
      );

      final medications = service.getDailyMedications();

      expect(medications.first.time, '08:00');
      expect(medications.last.time, '20:00');
    });

    test('Listeners are notified after adding medication', () {
      int notificationCount = 0;

      void listener() {
        notificationCount++;
      }

      service.addListener(listener);

      addTearDown(() {
        service.removeListener(listener);
      });

      service.addMedication(
        name: 'Test Medication',
        time: '08:00',
        compartment: 1,
      );

      expect(notificationCount, 1);
    });

    test('Medication list cannot be modified externally', () {
      service.addMedication(
        name: 'Test Medication',
        time: '08:00',
        compartment: 1,
      );

      final medications = service.getDailyMedications();

      expect(() => medications.clear(), throwsUnsupportedError);
    });
  });
}
