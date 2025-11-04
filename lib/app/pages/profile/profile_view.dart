import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  void _logout() {
    // di sini kamu bisa tambahkan logic hapus token / data user nanti
    Get.offAllNamed(AppRoutes.login); // langsung ke halaman login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Foto Profil
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/profile_placeholder.png'),
            ),
            const SizedBox(height: 16),

            // Nama Pengguna
            const Text(
              'Iman Setiawan',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Target: Turun 5kg dalam 1 bulan',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Kartu Informasi
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.fitness_center, color: Colors.green),
                      title: Text('Berat Badan Saat Ini'),
                      trailing: Text('70 kg'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.flag, color: Colors.green),
                      title: Text('Target Berat Badan'),
                      trailing: Text('65 kg'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.directions_walk, color: Colors.green),
                      title: Text('Target Langkah Harian'),
                      trailing: Text('8000 langkah'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Tombol Pengaturan
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.settings),
              label: const Text('Pengaturan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 32),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol Logout
            ElevatedButton.icon(
              onPressed: _logout,
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 32),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol kembali ke Home
            TextButton(
              onPressed: () => Get.offAllNamed(AppRoutes.home),
              child: const Text(
                'Kembali ke Dashboard',
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
