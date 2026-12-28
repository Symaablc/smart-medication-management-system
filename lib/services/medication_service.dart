import '../models/medication.dart';

class MedicationService {
  List<Medication> getDailyMedications() {
    return const [
      Medication(
        id: '1',
        name: 'İlaç A',
        time: '08:00',
        compartment: 1,
        isTaken: true,
      ),
      Medication(id: '2', name: 'İlaç B', time: '12:00', compartment: 2),
      Medication(id: '3', name: 'İlaç C', time: '18:00', compartment: 3),
      Medication(id: '4', name: 'İlaç D', time: '21:00', compartment: 4),
    ];
  }
}
