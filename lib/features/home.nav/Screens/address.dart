import 'package:flutter/material.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final addresses = const [
      ('Home', '965 S Chugach St APT 10', true),
      ('Office', '2450 5th Ave, Anchorage, Alaska', false),
      ('Parent\'s House', 'Vista Dr, Anchorage, Alaska', false),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Address')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemBuilder: (_, i) {
          final a = addresses[i];
          return ListTile(
            leading: const Icon(Icons.location_on_outlined),
            title: Row(children: [Text(a.$1), if (a.$3) const SizedBox(width: 8), if (a.$3) Chip(label: Text('Default'))]),
            subtitle: Text(a.$2),
          );
        },
        separatorBuilder: (_, __) => const Divider(),
        itemCount: addresses.length,
      ),
    );
  }
}
