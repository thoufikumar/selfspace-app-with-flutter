import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:selfspace/providers/journal_provider.dart';
import 'package:selfspace/screens/dream_category_screen.dart';
// --- MODIFICATION: Import the new sleep music screen ---
import 'package:selfspace/screens/guided_visualization_screen.dart';
import 'package:selfspace/screens/journal_entry_screen.dart';
import 'package:selfspace/screens/sleep_music_screen.dart';
import 'package:selfspace/widgets/recommendation_card.dart';

class RecommendationsSection extends StatelessWidget {
  const RecommendationsSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Recommendations",
          style: TextStyle(
            color: Colors.white70,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.85,
          children: [
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const GuidedVisualizationScreen())),
              child: const RecommendationCard(
                category: "Visualization",
                title: "Calm Scenery",
                description: "Transport your mind to a peaceful, imaginary place.",
                duration: "2 minutes",
                icon: Icons.landscape_outlined,
                cardColor: Color(0xFF8B79DA), // Purple
                iconBgColor: Color(0xFF6E5DB7),
              ),
            ),
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DreamCategoryScreen())),
              child: const RecommendationCard(
                category: "Activity",
                title: "AI Dream Story Teller",
                description: "Read your dreams with AI.",
                cardColor: Color(0xFF7087DA), // Blue
                iconBgColor: Color(0xFF536DC0),
              ),
            ),
            // --- MODIFICATION: This card now opens the Sleep Music player ---
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SleepMusicScreen())),
              child: const RecommendationCard(
                category: "Sleep",
                title: "Calm Music",
                description: "Soothing tracks for deep rest and focus.",
                icon: Icons.music_note_rounded,
                cardColor: Color(0xFFDA7092), // Pink
                iconBgColor: Color(0xFFBF5F80),
              ),
            ),
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const JournalEntryScreen())),
              child: const RecommendationCard(
                category: "Journal",
                title: "Write down your thoughts and feelings",
                cardColor: Color(0xFF70DA87), // Green
                iconBgColor: Color(0xFF5FBF6E),
              ),
            ),
          ],
        ),
      ],
    );
  }
}