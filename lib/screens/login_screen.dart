import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Akıllı İlaç Kutusu')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.medication_outlined,
                size: 90,
                color: Colors.teal,
              ),
              const SizedBox(height: 24),
              const Text(
                'Akıllı İlaç Takip Sistemi',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('Lütfen giriş türünü seçiniz.'),
              const SizedBox(height: 32),
              SizedBox(
                width: 240,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/user');
                  },
                  icon: const Icon(Icons.person),
                  label: const Text('Kullanıcı Girişi'),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 240,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/admin');
                  },
                  icon: const Icon(Icons.admin_panel_settings),
                  label: const Text('Yönetici Girişi'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
