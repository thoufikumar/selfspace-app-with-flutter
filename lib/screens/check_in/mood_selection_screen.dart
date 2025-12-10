import 'package:flutter/material.dart';
import 'package:selfspace/screens/check_in/contextual_followup_screen.dart';

class MoodMeterScreen extends StatefulWidget {
  const MoodMeterScreen({Key? key}) : super(key: key);

  @override
  State<MoodMeterScreen> createState() => _MoodMeterScreenState();
}

class _MoodMeterScreenState extends State<MoodMeterScreen>
    with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> moods = [
    {
      'emoji': '😭',
      'label': 'Very Sad',
      'color': Colors.blueGrey.shade700,
      'bg': Colors.blueGrey.shade100,
      'message': "It seems like today is really tough."
    },
    {
      'emoji': '😞',
      'label': 'Sad',
      'color': Colors.blue.shade600,
      'bg': Colors.blue.shade50,
      'message': "Feeling down is okay, take a deep breath."
    },
    {
      'emoji': '😠',
      'label': 'Angry',
      'color': Colors.red.shade800,
      'bg': Colors.red.shade100,
      'message': "It's okay to feel anger, acknowledge it calmly."
    },
    {
      'emoji': '😟',
      'label': 'Anxious',
      'color': Colors.purple.shade400,
      'bg': Colors.purple.shade50,
      'message': "Your feelings are valid. Let's explore this anxiety."
    },
    {
      'emoji': '😕',
      'label': 'Unhappy',
      'color': Colors.brown.shade400,
      'bg': Colors.brown.shade100,
      'message': "Not your best day, and that's alright."
    },
    {
      'emoji': '🤯',
      'label': 'Overwhelmed',
      'color': Colors.deepOrange.shade400,
      'bg': Colors.deepOrange.shade50,
      'message': "It sounds like you're carrying a lot right now."
    },
    {
      'emoji': '😴',
      'label': 'Tired',
      'color': Colors.indigo.shade300,
      'bg': Colors.indigo.shade50,
      'message': "Rest is productive. It's okay to feel tired."
    },
    {
      'emoji': '😐',
      'label': 'Neutral',
      'color': Colors.grey.shade600,
      'bg': Colors.grey.shade200,
      'message': "You're in a calm and balanced mood."
    },
    {
      'emoji': '😌',
      'label': 'Relaxed',
      'color': Colors.teal.shade300,
      'bg': Colors.teal.shade50,
      'message': "You seem peaceful and at ease."
    },
    {
      'emoji': '🙂',
      'label': 'Good',
      'color': Colors.lightGreen.shade600,
      'bg': Colors.lightGreen.shade100,
      'message': "Feeling good is wonderful, keep it up!"
    },
    {
      'emoji': '🤞',
      'label': 'Hopeful',
      'color': Colors.lightBlue.shade400,
      'bg': Colors.lightBlue.shade50,
      'message': "Hope is a powerful and beautiful feeling."
    },
    {
      'emoji': '😄',
      'label': 'Happy',
      'color': Colors.amber.shade700,
      'bg': Colors.amber.shade100,
      'message': "Happiness is shining through your day!"
    },
    {
      'emoji': '🥰',
      'label': 'Grateful',
      'color': Colors.pink.shade300,
      'bg': Colors.pink.shade50,
      'message': "It's wonderful to feel a sense of gratitude."
    },
    {
      'emoji': '🤩',
      'label': 'Excited',
      'color': Colors.orange.shade600,
      'bg': Colors.orange.shade100,
      'message': "Wow, your excitement is contagious!"
    },
  ];

  int selectedIndex = 7; // Neutral by default
  late Color bgColor;

  @override
  void initState() {
    super.initState();
    bgColor = moods[selectedIndex]['bg'];
  }

  void _onMoodSelected(int index) {
    setState(() {
      selectedIndex = index;
      bgColor = moods[index]['bg'];
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentMood = moods[selectedIndex];

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
        decoration: const BoxDecoration(
          color: Color(0xFF191937),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  "How are you feeling today?",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                SizedBox(
                  height: 100,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
                      child: Row(
                        // --- MODIFICATION: Removed MainAxisAlignment.center ---
                        children: List.generate(moods.length, (index) {
                          bool isSelected = selectedIndex == index;
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: GestureDetector(
                              onTap: () => _onMoodSelected(index),
                              child: AnimatedScale(
                                duration: const Duration(milliseconds: 300),
                                scale: isSelected ? 1.5 : 1.0,
                                child: Text(
                                  moods[index]['emoji'],
                                  style: TextStyle(
                                    fontSize: 40,
                                    color: isSelected ? moods[index]['color'] : Colors.white38,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Center(
                    child: Text(
                      currentMood['emoji'],
                      style: const TextStyle(fontSize: 140),
                    ),
                  ),
                ),
                Text(
                  currentMood['message'],
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, color: Colors.white70),
                ),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            ContextualFollowupScreen(mood: currentMood),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                        transitionDuration: const Duration(milliseconds: 600),
                      ),
                    );
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(30.0),
                      border: Border.all(
                        color: currentMood['color'],
                        width: 2.0,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: currentMood['color'].withOpacity(0.04),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Text(
                      "Continue",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: currentMood['color'],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}