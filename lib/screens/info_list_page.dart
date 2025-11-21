import 'package:flutter/material.dart';

class InfoListPage extends StatelessWidget {
  InfoListPage({super.key});

  final List<Map<String, String>> _items = [
    {
      'title': 'No more vendor lock-in: better flexibility, quality, and price',
      'detail':
          'We natively support any static raster* tiles! Bring your own tiles from your own server, the user device, a tile container, or another externally-operated tile server. Use any service, but always be free to change to get the best fit, quality, and price.',
    },
    {
      'title': 'Stress-free setup & easy-to-use',
      'detail':
          'Migrating from a commercial library (such as Google Maps) has never been easier. No more complex platform-specific setup, no more buggy & limited platform views (we are 100% pure-Flutter), and no more lacking-documentation & support. Just setup a simple widget, grab a string from your tile server, and you are done! And, it will work across all the platforms Flutter supports.',
    },
    {
      'title': 'Customize and expand endlessly',
      'detail':
          'Add interactive and highly customizable polygons, polylines, and markers (which support widget children) to your map easily and quickly. And because we are 100% Flutter, it is easy to add your own stuff on top without messing around in platform views.',
    },
    {
      'title': 'But do not just take it from us',
      'detail':
          'Hundreds of thousands of apps and users choose flutter_map for mapping in their Flutter app, making us Flutter №1 non-commercially aimed map client on pub.dev.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Informasi Flutter Map')),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        itemCount: _items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final item = _items[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(item['title']!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
                ),
                builder: (_) => Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title']!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(item['detail']!),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Tutup'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
