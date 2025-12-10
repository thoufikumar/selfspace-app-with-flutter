import 'package:flutter/material.dart';
import 'package:selfspace/constants/story_data.dart';
import 'package:selfspace/screens/story_reader_screen.dart';

class StoryListScreen extends StatelessWidget {
  final String category;
  const StoryListScreen({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final stories = storyData[category]!;
    return Scaffold(
      backgroundColor: const Color(0xFF191937),
      appBar: AppBar(
        title: Text(category, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white70),
      ),
      body: ListView.builder(
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final story = stories[index];
          return ListTile(
            title: Text(story['title']!, style: const TextStyle(color: Colors.white, fontSize: 18)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StoryReaderScreen(story: story)),
              );
            },
          );
        },
      ),
    );
  }
}