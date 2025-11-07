import 'package:flutter/material.dart';

class JourneyHistoryScreen extends StatelessWidget {
  const JourneyHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final journeys = [
      {'from': 'Central', 'to': 'Port Louis', 'date': '2025-11-01', 'fare': 3},
      {'from': 'Port Louis', 'to': 'Quay', 'date': '2025-10-30', 'fare': 2},
      {'from': 'Central', 'to': 'Quay', 'date': '2025-10-28', 'fare': 4},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Journey History')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: journeys.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (ctx, i) {
          final j = journeys[i];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.train),
              title: Text('${j['from']} → ${j['to']}'),
              subtitle: Text(j['date'] as String),
              trailing: Text('${j['fare']} coins'),
            ),
          );
        },
      ),
    );
  }
}
