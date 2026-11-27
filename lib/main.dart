import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/app_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      theme: AppTheme.lightTheme,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});


  final int d = 1;

  @override
  Widget build(BuildContext context) {
    // Perhitungan ukuran berdasarkan variabel d sesuai instruksi
    final double paddingCard = (16 + d).toDouble();
    final double roundedCard = (8 + d).toDouble();
    final double tinggiTombol = (40 + d).toDouble();
    final double roundedTombol = (4 + d).toDouble();
    final double ukuranAvatar = (40 + (2 * d)).toDouble();
    final double jarakNamaNIM = (8 + d).toDouble();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas Praktikum Flutter'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(roundedCard),
            ),
            child: Padding(
              padding: EdgeInsets.all(paddingCard),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 1. Foto profil atau ikon avatar
                  CircleAvatar(
                    radius: ukuranAvatar,
                    child: const Icon(Icons.person, size: 50), 
                    // Catatan: Anda juga bisa menggunakan backgroundImage: NetworkImage('URL_FOTO') untuk foto asli
                  ),
                  const SizedBox(height: 16),
                  
                  // 2. Nama lengkap (menggunakan Text biasa tanpa style)
                  const Text('Shafa Dhiya Raihanah'),
                  
                  SizedBox(height: jarakNamaNIM),
                  
                  // 3. NIM
                  const Text('NIM: 20240801371'),
                  
                  const SizedBox(height: 8),
                  
                  // 4. Program studi
                  const Text('Program Studi: Teknik Informatika'),
                  
                  const SizedBox(height: 8),
                  
                  // 5. Deskripsi singkat tentang diri sendiri
                  const Text(
                    'Halo, Semuanya sedang belajar menggunakan Flutter.',
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // 6. Tombol Kunjungi GitHub (Reusable Component)
                  AppButton(
                    label: 'Kunjungi GitHub Saya',
                    icon: Icons.open_in_new,
                    url: 'https://github.com/pearly-rhn', // TODO: Ganti dengan URL GitHub Anda
                    height: tinggiTombol,
                    borderRadius: roundedTombol,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
