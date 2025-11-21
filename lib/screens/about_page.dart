import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  final String username;
  const AboutPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 14),
            Text('Dibuat oleh', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                title: const Text(
                  'Bagas Arya Putra',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('NIM: 23552011328'),
                leading: const CircleAvatar(child: Icon(Icons.person)),
              ),
            ),
            const SizedBox(height: 12),
            Text('Pengguna saat ini: $username'),
            const SizedBox(height: 18),
            Text('Deskripsi', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            const Text(
              'Aplikasi Menunjukan implentasi flutter_map dengan dasar. Berkunjung pada dokumentasi official untuk informasi lebih https://docs.fleaflet.dev/.',
            ),
          ],
        ),
      ),
    );
  }
}
