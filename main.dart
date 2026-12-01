
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/destination_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => DestinationProvider(),
      child: const PastelTripApp(),
    ),
  );
}

class PastelTripApp extends StatelessWidget {
  const PastelTripApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PastelTrip',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8FB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB58CA8),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
