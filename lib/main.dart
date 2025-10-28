import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/customer_list_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: SukkahApp(),
    ),
  );
}

class SukkahApp extends StatelessWidget {
  const SukkahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SUKKAH Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CustomerListScreen(),
    );
  }
}
