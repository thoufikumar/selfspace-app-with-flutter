import 'package:flutter/material.dart';

class StoryReaderScreen extends StatelessWidget {
  final Map<String, String> story;
  const StoryReaderScreen({Key? key, required this.story}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191937),
      appBar: AppBar(
        title: Text(story['title']!, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white70),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Text(
          story['content']!,
          style: const TextStyle(color: Colors.white70, fontSize: 18, height: 1.6),
        ),
      ),
    );
  }
}