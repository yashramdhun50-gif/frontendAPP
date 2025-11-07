import 'package:flutter/material.dart';
import 'src/screen/login_screen.dart';
import 'src/screen/signup_screen.dart';
import 'src/screen/home_screen.dart';
import 'src/screen/wallet_screen.dart';
import 'src/screen/journey_history_screen.dart';
import 'src/screen/profile_screen.dart';
import 'src/screen/complaint_screen.dart';
import 'src/screen/payment_screen.dart';
import 'src/screen/maps_screen.dart';

void main() {
  runApp(const MetroUiOnlyApp());
}

class MetroUiOnlyApp extends StatelessWidget {
  const MetroUiOnlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Metro UI Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7FAFF),
      ),
      initialRoute: '/',
      routes: {
        '/': (c) => const LoginScreen(),
        '/signup': (c) => const SignupScreen(),
        '/home': (c) => const HomeScreen(),
        '/wallet': (c) => const WalletScreen(),
        '/journeys': (c) => const JourneyHistoryScreen(),
        '/profile': (c) => const ProfileScreen(),
        '/complaint': (c) => const ComplaintScreen(),
        '/payment': (c) => const PaymentScreen(),
        '/map': (c) => const MapsScreen(),
      },
    );
  }
}
