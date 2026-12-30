import 'package:flutter/material.dart';

class AnaEkran extends StatefulWidget {
  const AnaEkran({super.key});

  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  String blogYazisi = 'Uygulamaya Hoş Geldiniz';

  void kullaniciGoster() {
    setState(() {
      blogYazisi = 'İlaç Saatleri';
    });
  }

  void adminGoster() {
    setState(() {
      blogYazisi = 'İlaç Girdileri';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(blogYazisi),
          ElevatedButton(
            onPressed: kullaniciGoster,
            child: const Text('Kullanıcı Girişi'),
          ),
          ElevatedButton(
            onPressed: adminGoster,
            child: const Text('Yönetici Girişi'),
          ),
        ],
      ),
    );
  }
}
