import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    // mock user
    final name = 'Yash Ramdhun';
    final email = 'yash@example.com';

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(children: [
          CircleAvatar(radius: 44, child: Text(name[0], style: const TextStyle(fontSize: 28))),
          const SizedBox(height: 12),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 6),
          Text(email),
          const SizedBox(height: 20),
          ElevatedButton.icon(onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')), icon: const Icon(Icons.logout), label: const Text('Logout (mock)')),
        ]),
      ),
    );
  }
}
