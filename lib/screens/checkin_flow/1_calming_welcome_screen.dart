// lib/screens/check_in/welcomescreen.dart

import 'dart:async'; // Import the async library for the Timer
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:selfspace/screens/check_in/mood_selection_screen.dart';

// Converted to a StatefulWidget to manage the timer for auto-navigation.
class CalmingWelcomeScreen extends StatefulWidget {
  const CalmingWelcomeScreen({Key? key}) : super(key: key);

  @override
  State<CalmingWelcomeScreen> createState() => _CalmingWelcomeScreenState();
}

class _CalmingWelcomeScreenState extends State<CalmingWelcomeScreen> {
  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    // Start a 5-second timer.
    Timer(const Duration(seconds: 5), () {
      // When the timer is up, navigate to the next screen.
      // We use pushReplacement to prevent the user from going back to this screen.
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MoodMeterScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191937),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 300,
              child: Lottie.asset(
                'assets/Gradient Loading.json',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'SelfSpace',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            // The "Get Started" button has been removed.
          ],
        ),
      ),
    );
  }
}