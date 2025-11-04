import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class ActivityView extends StatelessWidget {
  const ActivityView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> activityList = [
      {'title': 'Lari Pagi', 'distance': '5 km', 'duration': '30 menit'},
      {'title': 'Jalan Sore', 'distance': '3 km', 'duration': '45 menit'},
      {'title': 'Yoga', 'distance': '-', 'duration': '60 menit'},
      {'title': 'Bersepeda', 'distance': '10 km', 'duration': '40 menit'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Aktivitas'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Log Aktivitas Anda',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                itemCount: activityList.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final activity = activityList[index];
                  return ListTile(
                    leading: const Icon(Icons.directions_run, color: Colors.green),
                    title: Text(activity['title'] ?? ''),
                    subtitle: Text(
                      'Jarak: ${activity['distance']} • Durasi: ${activity['duration']}',
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Get.offAllNamed(AppRoutes.home),
                icon: const Icon(Icons.home),
                label: const Text('Kembali ke Home'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
