import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:selfspace/models/mood_log.dart';
import 'package:selfspace/providers/journal_provider.dart';
import 'package:selfspace/screens/check_in/home_screen.dart';

class ReflectionSummaryScreen extends StatefulWidget {
  final Map<String, dynamic> mood;
  final List<String> userAnswers;

  const ReflectionSummaryScreen({
    Key? key,
    required this.mood,
    required this.userAnswers,
  }) : super(key: key);

  @override
  State<ReflectionSummaryScreen> createState() => _ReflectionSummaryScreenState();
}

class _ReflectionSummaryScreenState extends State<ReflectionSummaryScreen> {
  bool _isLoading = true;
  String _loadingText = "Analyzing your reflection...";
  Timer? _quoteTimer;

  static const List<String> _quotes = [
    "Analyzing your reflection...",
    "Connecting the dots...",
    "Thinking about you...",
    "Finding the right words...",
    "Almost there..."
  ];

  @override
  void initState() {
    super.initState();
    _startLoadingSequence();
  }

  void _startLoadingSequence() {
    int quoteIndex = 0;
    _quoteTimer = Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (mounted) {
        setState(() {
          quoteIndex = (quoteIndex + 1) % _quotes.length;
          _loadingText = _quotes[quoteIndex];
        });
      }
    });

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _quoteTimer?.cancel();
        });
      }
    });
  }

  @override
  void dispose() {
    _quoteTimer?.cancel();
    super.dispose();
  }

  RichText _generateAnalysis() {
    final String moodLabel = widget.mood['label'];
    final String lastAnswer = widget.userAnswers.isNotEmpty ? widget.userAnswers.last : "";
    String identifiedThought = "your feelings";

    final startIndex = lastAnswer.indexOf("(");
    final endIndex = lastAnswer.indexOf(")");
    if (startIndex != -1 && endIndex != -1) {
      identifiedThought = lastAnswer.substring(startIndex + 1, endIndex);
    }

    String baseAnalysis;
    if (['Happy', 'Good', 'Excited', 'Relaxed', 'Grateful', 'Hopeful'].contains(moodLabel)) {
      baseAnalysis = "It's wonderful that you're feeling $moodLabel. It seems your positive feelings are connected to thoughts about ";
    } else {
      baseAnalysis = "It's completely okay to feel $moodLabel. It appears these feelings are linked to a thought pattern of ";
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        // --- MODIFICATION: Changed base text style to light grey ---
        style: const TextStyle(fontSize: 18, color: Colors.white70, height: 1.5),
        children: [
          TextSpan(text: baseAnalysis),
          TextSpan(
            text: "'$identifiedThought'.",
            style: TextStyle(fontWeight: FontWeight.bold, color: widget.mood['color']),
          ),
          const TextSpan(text: "\n\nAcknowledging this is a powerful first step to understanding yourself better."),
        ],
      ),
    );
  }

  Widget _buildLoadingView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Lottie.asset(
          'assets/Loading.json', // Your path here
          height: 200,
        ),
        const SizedBox(height: 24),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
          child: Text(
            _loadingText,
            key: ValueKey<String>(_loadingText),
            textAlign: TextAlign.center,
            // --- MODIFICATION: Changed text color ---
            style: const TextStyle(fontSize: 18, color: Colors.white70),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.mood['emoji'],
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 100)),
        const SizedBox(height: 24),
        const Text(
          "Your Reflection",
          textAlign: TextAlign.center,
          // --- MODIFICATION: Changed text color ---
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 16),
        _generateAnalysis(),
        const Spacer(),
        // --- MODIFICATION: Replaced ElevatedButton with GestureDetector for custom styling ---
        GestureDetector(
          onTap: () {
            final newLog = MoodLog(
              mood: widget.mood['emoji'],
              tags: widget.userAnswers,
              timestamp: DateTime.now(),
            );
            context.read<JournalProvider>().addLog(newLog);
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const HomeScreen()),
              (Route<dynamic> route) => false,
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(30.0),
              border: Border.all(
                color: widget.mood['color'],
                width: 2.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.mood['color'].withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              "Continue",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: widget.mood['color'],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- MODIFICATION: Changed background color ---
      backgroundColor: const Color(0xFF191937),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 800),
            child: _isLoading ? _buildLoadingView() : _buildSummaryView(),
          ),
        ),
      ),
    );
  }
}