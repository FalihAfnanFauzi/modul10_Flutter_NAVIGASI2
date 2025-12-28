import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Navigasi Flutter',
      // Definisikan Named Routes di sini
      initialRoute: '/',
      routes: {
        '/': (context) => const MainScreen(), // Halaman awal dengan Tab Bar
        '/profile': (context) => const ProfilePage(), // Halaman Profil terpisah
        '/settings': (context) => const SettingsPage(), // Halaman Pengaturan terpisah
      },
    );
  }
}

// Widget utama yang menampung Tab Bar
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Jumlah Tab (Home, Profile, Settings)
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Navigasi & Tab Bar'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          // Implementasi Tab Bar di bagian bawah AppBar
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.yellow,
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.person), text: 'Profil'),
              Tab(icon: Icon(Icons.settings), text: 'Settings'),
            ],
          ),
        ),
        // Isi konten sesuai Tab yang dipilih
        body: const TabBarView(
          children: [
            HomePage(),      // Tab 1: Menampilkan Halaman Home
            ProfilePage(),   // Tab 2: Menampilkan Halaman Profil (versi Tab)
            SettingsPage(),  // Tab 3: Menampilkan Halaman Settings (versi Tab)
          ],
        ),
      ),
    );
  }
}