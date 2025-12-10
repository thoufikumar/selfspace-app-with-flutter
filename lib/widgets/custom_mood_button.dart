// lib/widgets/custom_mood_button.dart

import 'package:flutter/material.dart';

class CustomMoodButton extends StatelessWidget {
  final String moodEmoji;
  final VoidCallback onPressed;

  const CustomMoodButton({
    Key? key,
    required this.moodEmoji,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          shape: BoxShape.circle,
        ),
        child: Text(
          moodEmoji,
          style: const TextStyle(fontSize: 40),
        ),
      ),
    );
  }
}