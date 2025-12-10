import 'package:flutter/material.dart';
import 'package:selfspace/screens/breathing_exercise_screen.dart';
// Import the breathing exercise screen to navigate to it.

class GratefulnessCard extends StatelessWidget {
  const GratefulnessCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // --- MODIFICATION: Make the card fill the horizontal space ---
      width: double.infinity,
      // -----------------------------------------------------------
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF4A4E6C), // Card background color
        borderRadius: BorderRadius.circular(20),
        // Decoration image for the dreamcatcher graphic
        image: const DecorationImage(
          image: AssetImage('assets/images/dreamcatcher.png'), // Ensure this asset exists
          alignment: Alignment.bottomRight,
          fit: BoxFit.contain,
          opacity: 0.7,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "What can you be\ngrateful for today?",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            // When pressed, this button navigates to the breathing exercise screen.
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BreathingExerciseScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8B79DA), // Button color
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text("Meditation"),
          ),
        ],
      ),
    );
  }
}