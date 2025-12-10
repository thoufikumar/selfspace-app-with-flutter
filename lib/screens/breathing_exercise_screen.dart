import 'dart:async';
import 'package:flutter/material.dart';
import 'package:selfspace/widgets/breathing_circle_animation.dart';

class BreathingExerciseScreen extends StatefulWidget {
  const BreathingExerciseScreen({Key? key}) : super(key: key);

  @override
  State<BreathingExerciseScreen> createState() =>
      _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  Timer? _timer;
  
  bool _isExercising = false;
  int _currentStep = 0;
  
  final List<Map<String, dynamic>> _steps = [
    {'instruction': 'Breathe In...', 'duration': 4},
    {'instruction': 'Hold', 'duration': 7},
    {'instruction': 'Breathe Out...', 'duration': 8},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4), 
    );
  }

  void _startExercise() {
    if (!_isExercising) return;

    _controller.duration = Duration(seconds: _steps[_currentStep]['duration']);
    
    if (_currentStep == 0) { // Breathe In
      _controller.forward(from: 0.0);
    } else if (_currentStep == 2) { // Breathe Out
      _controller.reverse(from: 1.0);
    }

    _timer = Timer(Duration(seconds: _steps[_currentStep]['duration']), () {
      if (!_isExercising) return;
      setState(() {
        _currentStep = (_currentStep + 1) % _steps.length;
        _startExercise();
      });
    });
  }

  void _toggleExercise() {
    setState(() {
      _isExercising = !_isExercising;

      if (_isExercising) {
        _currentStep = 0;
        _startExercise();
      } else {
        _timer?.cancel();
        _controller.stop();
        _controller.reset();
        _currentStep = 0;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191937),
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
            const SizedBox(height: 40),
            const Text(
              "Mindful Breathing",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              "Follow the circle and instructions to calm your mind.",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white70, fontSize: 16, height: 1.5),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BreathingCircleAnimation(animation: _controller),
                    const SizedBox(height: 60),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      transitionBuilder: (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                      child: Text(
                        _isExercising
                            ? _steps[_currentStep]['instruction']
                            : "Press Start to Begin",
                        key: ValueKey<String>(_isExercising
                            ? _steps[_currentStep]['instruction']
                            : "default"),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _toggleExercise,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B79DA),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  _isExercising ? "Stop" : "Start",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}