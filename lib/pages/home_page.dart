import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.home, size: 100, color: Colors.blue),
          const SizedBox(height: 20),
          const Text(
            'Ini Halaman Utama',
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 40),

          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
            icon: const Icon(Icons.person),
            label: const Text('Pergi ke Profil'),
          ),

          const SizedBox(height: 10),

          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
            icon: const Icon(Icons.settings),
            label: const Text('Pergi ke Pengaturan'),
          ),
        ],
      ),
    );
  }
}
