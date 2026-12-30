import 'package:flutter/foundation.dart';
import '../models/medication.dart';

class MedicationService extends ChangeNotifier {
  static final MedicationService _instance = MedicationService._internal();

  factory MedicationService() => _instance;

  MedicationService._internal();

  int _nextId = 5;

  final List<Medication> _medications = [
    const Medication(
      id: '1',
      name: 'İlaç A',
      time: '08:00',
      compartment: 1,
      isTaken: true,
    ),
    const Medication(id: '2', name: 'İlaç B', time: '12:00', compartment: 2),
    const Medication(id: '3', name: 'İlaç C', time: '18:00', compartment: 3),
    const Medication(id: '4', name: 'İlaç D', time: '21:00', compartment: 4),
  ];

  List<Medication> getDailyMedications() {
    final sortedList = List<Medication>.of(_medications);

    sortedList.sort((a, b) => a.time.compareTo(b.time));

    return List.unmodifiable(sortedList);
  }

  void addMedication({
    required String name,
    required String time,
    required int compartment,
  }) {
    final medication = Medication(
      id: '${_nextId++}',
      name: name,
      time: time,
      compartment: compartment,
    );

    _medications.add(medication);
    notifyListeners();
  }

  void updateMedication(Medication medication) {
    final index = _medications.indexWhere((item) => item.id == medication.id);

    if (index == -1) return;

    _medications[index] = medication;
    notifyListeners();
  }

  void deleteMedication(String id) {
    _medications.removeWhere((item) => item.id == id);

    notifyListeners();
  }

  void updateMedicationStatus(String id, bool isTaken) {
    final index = _medications.indexWhere((item) => item.id == id);

    if (index == -1) return;

    _medications[index] = _medications[index].copyWith(isTaken: isTaken);

    notifyListeners();
  }
}
