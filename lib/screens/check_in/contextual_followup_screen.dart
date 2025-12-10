import 'package:flutter/material.dart';
import 'package:selfspace/constants/cbt_data.dart';
import 'package:selfspace/screens/check_in/reflection_summary_screen.dart';

class ContextualFollowupScreen extends StatefulWidget {
  final Map<String, dynamic> mood;

  const ContextualFollowupScreen({Key? key, required this.mood})
      : super(key: key);

  @override
  State<ContextualFollowupScreen> createState() =>
      _ContextualFollowupScreenState();
}

class _ContextualFollowupScreenState extends State<ContextualFollowupScreen> {
  final List<Map<String, dynamic>> _questionHistory = [];
  final List<String> _userAnswers = [];
  Map<String, dynamic>? currentQuestion;

  @override
  void initState() {
    super.initState();
    final initialQuestion = cbtBranchingQuestions[widget.mood['label']];
    if (initialQuestion != null) {
      _questionHistory.add(initialQuestion);
      currentQuestion = initialQuestion;
    }
  }

  void _onAnswerSelected(Map<String, dynamic> answer) {
    _userAnswers.add(answer['text']);
    print("User answers so far: $_userAnswers");

    if (answer.containsKey('follow_up') && answer['follow_up'] != null) {
      setState(() {
        _questionHistory.add(answer['follow_up']);
        currentQuestion = _questionHistory.last;
      });
    } else {
      print("Finished CBT path. Navigating to summary.");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ReflectionSummaryScreen(
            mood: widget.mood,
            userAnswers: _userAnswers,
          ),
        ),
      );
    }
  }

  void _goBack() {
    if (_questionHistory.length > 1) {
      setState(() {
        _questionHistory.removeLast();
        _userAnswers.removeLast();
        currentQuestion = _questionHistory.last;
      });
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (currentQuestion == null) {
      // ... (This fallback view remains unchanged)
      return Scaffold(
        backgroundColor: widget.mood['bg'],
        appBar: AppBar(
            title: const Text("All Done!"),
            backgroundColor: Colors.transparent,
            elevation: 0,
            foregroundColor: Colors.black87),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.mood['emoji'],
                    style: const TextStyle(fontSize: 80)),
                const SizedBox(height: 20),
                const Text(
                  "Thanks for checking in! We're developing more insights for this mood.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final List<Map<String, dynamic>> answers =
        List<Map<String, dynamic>>.from(currentQuestion!['answers']);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topCenter,
            radius: 1.2,
            colors: [widget.mood['bg'].withOpacity(0.5), const Color(0xFF191937)],
            stops: const [0.0, 0.8],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: _goBack,
            ),
            title: Text("Reflecting on: ${widget.mood['label']}"),
            backgroundColor: Colors.transparent,
            elevation: 0,
            foregroundColor: Colors.white,
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  final slideAnimation = Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(animation);
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: slideAnimation,
                      child: child,
                    ),
                  );
                },
                child: Column(
                  key: ValueKey<String>(currentQuestion!['question']),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      currentQuestion!['question'],
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    Expanded(
                      child: ListView.builder(
                        itemCount: answers.length,
                        itemBuilder: (context, index) {
                          final answer = answers[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              // Initial state: no extra shadow
                            ),
                            child: Material(
                              color: const Color.fromARGB(255, 110, 116, 158).withOpacity(0.5),
                              borderRadius: BorderRadius.circular(15),
                              child: InkWell(
                                onTap: () => _onAnswerSelected(answer),
                                borderRadius: BorderRadius.circular(15),
                                // --- MODIFICATION START ---
                                splashColor: widget.mood['color'].withOpacity(0.3), // Stronger splash
                                highlightColor: Colors.transparent, // Highlight managed by shadow below
                                child: Ink( // Use Ink for border and dynamic shadow
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: widget.mood['color'], // 1px border with emoji mapped color
                                      width: 1.0,
                                    ),
                                    boxShadow: [
                                      // Only show shadow on tap (handled by InkWell's tap animation implicitly)
                                      // For a more explicit "drop shadow on tap",
                                      // you might use a StatefulWidget and animate boxShadow,
                                      // but InkWell's default visual feedback is often sufficient.
                                      // Keeping the previous shadow for a consistent look until tapped
                                      BoxShadow(
                                        color: widget.mood['color'].withOpacity(0.1), // Subtle initial shadow
                                        blurRadius: 4,
                                        spreadRadius: 0.5,
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text(
                                      answer['text'],
                                      textAlign: TextAlign.center,
                                      style: const TextStyle( // Change text color to white
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                // --- MODIFICATION END ---
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}