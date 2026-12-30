import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_2/models/medication.dart';

void main() {
  group('Medication Model Tests', () {
    const medication = Medication(
      id: '1',
      name: 'Test Medication',
      time: '08:00',
      compartment: 1,
    );

    test('Medication is created correctly', () {
      expect(medication.id, '1');
      expect(medication.name, 'Test Medication');
      expect(medication.time, '08:00');
      expect(medication.compartment, 1);
    });

    test('Default medication status is false', () {
      expect(medication.isTaken, false);
    });

    test('Medication status can be updated', () {
      final updated = medication.copyWith(isTaken: true);
      expect(updated.isTaken, true);
    });

    test('Medication name can be updated', () {
      final updated = medication.copyWith(name: 'Updated Medication');
      expect(updated.name, 'Updated Medication');
    });

    test('Medication time can be updated', () {
      final updated = medication.copyWith(time: '14:30');
      expect(updated.time, '14:30');
    });

    test('Medication compartment can be updated', () {
      final updated = medication.copyWith(compartment: 3);
      expect(updated.compartment, 3);
    });

    test('Original medication remains unchanged', () {
      final updated = medication.copyWith(
        name: 'New Medication',
        isTaken: true,
      );

      expect(medication.name, 'Test Medication');
      expect(medication.isTaken, false);
      expect(updated.name, 'New Medication');
      expect(updated.isTaken, true);
    });

    test('Medication ID remains unchanged', () {
      final updated = medication.copyWith(name: 'New Name');
      expect(updated.id, medication.id);
    });
  });
}
