import 'package:flutter/material.dart';

import '../models/medication.dart';
import '../services/medication_service.dart';
import '../widgets/medication_card.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final MedicationService _service = MedicationService();

  late List<Medication> _medications;

  int get totalCount => _medications.length;

  int get takenCount => _medications.where((item) => item.isTaken).length;

  int get pendingCount => totalCount - takenCount;

  double get progress => totalCount == 0 ? 0 : takenCount / totalCount;

  @override
  void initState() {
    super.initState();

    _medications = _service.getDailyMedications();

    _service.addListener(_refreshMedications);
  }

  void _refreshMedications() {
    setState(() {
      _medications = _service.getDailyMedications();
    });
  }

  @override
  void dispose() {
    _service.removeListener(_refreshMedications);
    super.dispose();
  }

  void updateMedication(int index, bool? value) {
    _service.updateMedicationStatus(_medications[index].id, value ?? false);
  }

  Widget buildSummaryCard(String title, int value, IconData icon, Color color) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget buildProgressCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00695C), Color(0xFF009688)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hoş Geldiniz!',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 8),
          const Text(
            'İlaç Takibim',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Günlük ilaç programınız',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Günlük İlerleme',
                style: TextStyle(color: Colors.white),
              ),
              Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            minHeight: 9,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ],
      ),
    );
  }

  Widget buildDeviceCard() {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.memory, color: Colors.teal, size: 36),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Akıllı İlaç Kutusu',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('ESP32 - Simülasyon Modu'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: List.generate(4, (index) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.teal.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.medication_liquid,
                            color: Colors.teal,
                            size: 30,
                          ),
                          const SizedBox(height: 8),
                          Text('Hazne ${index + 1}'),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Medication'),
        actions: [
          IconButton(
            tooltip: 'Çıkış Yap',
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              buildProgressCard(),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: buildSummaryCard(
                      'Planlanan',
                      totalCount,
                      Icons.calendar_today,
                      Colors.blue,
                    ),
                  ),
                  Expanded(
                    child: buildSummaryCard(
                      'Alındı',
                      takenCount,
                      Icons.check_circle_outline,
                      Colors.green,
                    ),
                  ),
                  Expanded(
                    child: buildSummaryCard(
                      'Bekleyen',
                      pendingCount,
                      Icons.access_time,
                      Colors.orange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Bugünkü İlaç Programı',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...List.generate(
                _medications.length,
                (index) => MedicationCard(
                  medication: _medications[index],
                  onChanged: (value) {
                    updateMedication(index, value);
                  },
                ),
              ),
              const SizedBox(height: 24),
              buildDeviceCard(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
