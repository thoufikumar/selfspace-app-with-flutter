import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:selfspace/providers/journal_provider.dart';
import 'package:selfspace/screens/checkin_flow/1_calming_welcome_screen.dart';
// --- MODIFICATION: Corrected the import path for your welcome screen ---
import 'package:selfspace/screens/checkin_flow/1_calming_welcome_screen.dart'; 

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => JournalProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SelfSpace',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      // Set the calming welcome screen as the initial screen.
      // This screen should handle navigating to the HomeScreen after a few seconds.
      home: const CalmingWelcomeScreen(), 
    );
  }
}