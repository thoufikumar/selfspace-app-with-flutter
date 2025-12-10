import 'dart:async';
import 'package:flutter/material.dart';

class GuidedVisualizationScreen extends StatefulWidget {
  const GuidedVisualizationScreen({Key? key}) : super(key: key);

  @override
  State<GuidedVisualizationScreen> createState() =>
      _GuidedVisualizationScreenState();
}

class _GuidedVisualizationScreenState extends State<GuidedVisualizationScreen> {
  int _currentStep = 0;
  Timer? _timer;

  // Define the sequence of text prompts for the visualization.
  final List<String> _steps = [
    "Find a comfortable position and gently close your eyes.",
    "Imagine yourself walking on a quiet, sandy beach at sunrise.",
    "Feel the soft, cool sand beneath your feet.",
    "Hear the gentle rhythm of waves washing ashore.",
    "A soft, warm breeze touches your skin.",
    "Watch the sun paint the sky with hues of orange and pink.",
    "With every breath, you feel more calm and at peace.",
    "Stay here for a moment, enjoying the tranquility.",
  ];

  @override
  void initState() {
    super.initState();
    _startVisualization();
  }

  void _startVisualization() {
    // A timer to automatically advance to the next prompt every 6 seconds.
    _timer = Timer.periodic(const Duration(seconds: 6), (timer) {
      if (_currentStep < _steps.length - 1) {
        if (mounted) {
          setState(() {
            _currentStep++;
          });
        }
      } else {
        timer.cancel(); // Stop the timer when the sequence is over.
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191937), // Dark theme
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white70),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              "Calm Scenery",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            // The main animated text area
            Expanded(
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 1500),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  child: Text(
                    _steps[_currentStep],
                    key: ValueKey<int>(_currentStep),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 22,
                      height: 1.6,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
            ),
            // A button to finish the exercise early
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B79DA).withOpacity(0.8),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Finish", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}