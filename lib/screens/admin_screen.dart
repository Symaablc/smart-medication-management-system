import 'package:flutter/material.dart';

import '../models/medication.dart';
import '../services/medication_service.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final MedicationService _service = MedicationService();

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();

  TimeOfDay _selectedTime = const TimeOfDay(hour: 8, minute: 0);

  int _selectedCompartment = 1;

  Medication? _editingMedication;

  @override
  void initState() {
    super.initState();
    _service.addListener(_refresh);
  }

  void _refresh() {
    setState(() {});
  }

  @override
  void dispose() {
    _service.removeListener(_refresh);
    _nameController.dispose();
    super.dispose();
  }

  String formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');

    return '$hour:$minute';
  }

  Future<void> selectTime() async {
    final result = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (!mounted) return;

    if (result != null) {
      setState(() {
        _selectedTime = result;
      });
    }
  }

  void resetForm() {
    _nameController.clear();

    setState(() {
      _selectedCompartment = 1;
      _selectedTime = const TimeOfDay(hour: 8, minute: 0);
      _editingMedication = null;
    });
  }

  void saveMedication() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final name = _nameController.text.trim();
    final time = formatTime(_selectedTime);

    final editing = _editingMedication;

    if (editing == null) {
      _service.addMedication(
        name: name,
        time: time,
        compartment: _selectedCompartment,
      );
    } else {
      _service.updateMedication(
        editing.copyWith(
          name: name,
          time: time,
          compartment: _selectedCompartment,
          isTaken: false,
        ),
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          editing == null
              ? 'İlaç başarıyla eklendi.'
              : 'İlaç başarıyla güncellendi.',
        ),
      ),
    );

    resetForm();
  }

  void editMedication(Medication medication) {
    final parts = medication.time.split(':');

    setState(() {
      _editingMedication = medication;
      _nameController.text = medication.name;

      _selectedTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );

      _selectedCompartment = medication.compartment;
    });
  }

  Future<void> deleteMedication(Medication medication) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('İlaç Sil'),
        content: Text('${medication.name} silinsin mi?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text('İptal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text('Sil'),
          ),
        ],
      ),
    );

    if (!mounted) return;

    if (confirmed == true) {
      if (_editingMedication?.id == medication.id) {
        resetForm();
      }

      _service.deleteMedication(medication.id);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('İlaç silindi.')));
    }
  }

  Widget buildSummaryCard(String title, int value, IconData icon) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: Colors.teal, size: 28),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget buildMedicationForm() {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _editingMedication == null
                    ? 'Yeni İlaç Tanımla'
                    : 'İlacı Düzenle',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.person),
                title: Text('Demo Kullanıcı'),
                subtitle: Text('Örnek kullanıcı hesabı'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'İlaç Adı',
                  prefixIcon: Icon(Icons.medication_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'İlaç adı boş bırakılamaz.';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: selectTime,
                icon: const Icon(Icons.access_time),
                label: Text(
                  'İlaç Saati: '
                  '${formatTime(_selectedTime)}',
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'İlaç Haznesi',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: List.generate(4, (index) {
                  final number = index + 1;

                  return ChoiceChip(
                    label: Text('Hazne $number'),
                    avatar: const Icon(Icons.medication_liquid, size: 18),
                    selected: _selectedCompartment == number,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCompartment = number;
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: saveMedication,
                  icon: Icon(
                    _editingMedication == null ? Icons.add : Icons.save,
                  ),
                  label: Text(
                    _editingMedication == null
                        ? 'İlaç Ekle'
                        : 'Değişiklikleri Kaydet',
                  ),
                ),
              ),
              if (_editingMedication != null)
                Center(
                  child: TextButton(
                    onPressed: resetForm,
                    child: const Text('İptal'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildMedicationTile(Medication medication) {
    return Card(
      elevation: 0,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: const CircleAvatar(child: Icon(Icons.medication_outlined)),
        title: Text(
          medication.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${medication.time} • '
          'Hazne ${medication.compartment}',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Düzenle',
              onPressed: () {
                editMedication(medication);
              },
              icon: const Icon(Icons.edit_outlined, color: Colors.teal),
            ),
            IconButton(
              tooltip: 'Sil',
              onPressed: () {
                deleteMedication(medication);
              },
              icon: const Icon(Icons.delete_outline, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final medications = _service.getDailyMedications();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yönetici Paneli'),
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
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00695C), Color(0xFF009688)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Yönetim Merkezi',
                      style: TextStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Yönetici Paneli',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Kullanıcı ve ilaç yönetimi',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: buildSummaryCard(
                      'Kullanıcı',
                      1,
                      Icons.people_outline,
                    ),
                  ),
                  Expanded(
                    child: buildSummaryCard(
                      'İlaçlar',
                      medications.length,
                      Icons.medication_outlined,
                    ),
                  ),
                  Expanded(
                    child: buildSummaryCard(
                      'Hazneler',
                      4,
                      Icons.inventory_2_outlined,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              buildMedicationForm(),
              const SizedBox(height: 24),
              const Text(
                'Tanımlı İlaçlar',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (medications.isEmpty)
                const Center(child: Text('Henüz ilaç eklenmedi.')),
              ...medications.map(buildMedicationTile),
            ],
          ),
        ),
      ),
    );
  }
}
