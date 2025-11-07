import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _balance = 50;
  String _journeyStatus = 'Not in journey';

  void _simulateEnter() {
    setState(() => _journeyStatus = 'Entered Central Station (mock)');
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mock: entry detected')));
  }

  void _simulateExit() {
    setState(() {
      _journeyStatus = 'Not in journey';
      _balance = (_balance - 3).clamp(0, 9999);
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mock: exit detected — 3 coins deducted')));
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final items = [
      {'title': 'Wallet', 'icon': Icons.account_balance_wallet, 'route': '/wallet'},
      {'title': 'Journey History', 'icon': Icons.history, 'route': '/journeys'},
      {'title': 'Map', 'icon': Icons.map_outlined, 'route': '/map'},
      {'title': 'Top-up', 'icon': Icons.payment, 'route': '/payment'},
      {'title': 'Complaint', 'icon': Icons.report_problem_outlined, 'route': '/complaint'},
      {'title': 'Profile', 'icon': Icons.person, 'route': '/profile'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Metro Dashboard'),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () => Navigator.pushReplacementNamed(context, '/'), icon: const Icon(Icons.logout)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              leading: const Icon(Icons.account_balance_wallet_outlined),
              title: const Text('Virtual wallet'),
              subtitle: Text('$_balance coins'),
              trailing: ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/wallet'), child: const Text('Manage')),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('Journey status'),
              subtitle: Text(_journeyStatus),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(onPressed: _simulateEnter, icon: const Icon(Icons.login)),
                IconButton(onPressed: _simulateExit, icon: const Icon(Icons.logout)),
              ]),
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: items.map((it) {
                return InkWell(
                  onTap: () => Navigator.pushNamed(context, it['route'] as String),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(color: primary.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(it['icon'] as IconData, size: 44, color: primary),
                      const SizedBox(height: 8),
                      Text(it['title'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                    ]),
                  ),
                );
              }).toList(),
            ),
          ),
        ]),
      ),
    );
  }
}
