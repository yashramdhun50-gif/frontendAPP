import 'package:flutter/material.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});
  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  int _balance = 50;
  // ignore: unused_field
  bool _loading = false;

  Future<void> _addCoins(int c) async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    setState(() {
      _balance += c;
      _loading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added $c coins (mock)')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wallet')),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.account_balance_wallet_outlined),
              title: const Text('Balance'),
              subtitle: Text('$_balance coins'),
              trailing: IconButton(onPressed: () {}, icon: const Icon(Icons.refresh)),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Top-up (mock)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(spacing: 10, children: [
            ElevatedButton(onPressed: () => _addCoins(5), child: const Text('+5')),
            ElevatedButton(onPressed: () => _addCoins(10), child: const Text('+10')),
            ElevatedButton(onPressed: () => _addCoins(20), child: const Text('+20')),
          ]),
          const SizedBox(height: 20),
          Expanded(child: Center(child: Text('Transactions (mock)'))),
        ]),
      ),
    );
  }
}
