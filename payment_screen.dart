import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selected = 5;
  bool _loading = false;

  Future<void> _pay() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Top-up +$_selected coins (mock)')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final opts = [5, 10, 20];
    return Scaffold(
      appBar: AppBar(title: const Text('Top-up Wallet')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const Text('Select amount', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(spacing: 10, children: opts.map((o) => ChoiceChip(selected: _selected == o, label: Text('$o coins'), onSelected: (_) => setState(() => _selected = o))).toList()),
          const SizedBox(height: 20),
          _loading ? const CircularProgressIndicator() : SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _pay, child: const Text('Pay (mock)'))),
        ]),
      ),
    );
  }
}
