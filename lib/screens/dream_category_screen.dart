import 'package:flutter/material.dart';
import 'package:selfspace/constants/story_data.dart';
import 'package:selfspace/screens/story_list_screen.dart';

class DreamCategoryScreen extends StatelessWidget {
  const DreamCategoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final categories = storyData.keys.toList();
    return Scaffold(
      backgroundColor: const Color(0xFF191937),
      appBar: AppBar(
        title: const Text("Choose a Dreamscape", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white70),
      ),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return ListTile(
            title: Text(category, style: const TextStyle(color: Colors.white, fontSize: 20)),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StoryListScreen(category: category)),
              );
            },
          );
        },
      ),
    );
  }
}