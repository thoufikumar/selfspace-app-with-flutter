import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:selfspace/providers/journal_provider.dart';

class JournalEntryScreen extends StatefulWidget {
  const JournalEntryScreen({Key? key}) : super(key: key);

  @override
  State<JournalEntryScreen> createState() => _JournalEntryScreenState();
}

class _JournalEntryScreenState extends State<JournalEntryScreen> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _saveNote() {
    if (_textController.text.isNotEmpty) {
      context.read<JournalProvider>().addNoteToLatestLog(_textController.text);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note saved!')),
      );
      Navigator.pop(context);
    } else {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note cannot be empty.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191937),
      appBar: AppBar(
        title: const Text("New Journal Entry", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white70),
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: Colors.white),
            onPressed: _saveNote,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextField(
          controller: _textController,
          autofocus: true,
          style: const TextStyle(color: Colors.white, fontSize: 18),
          maxLines: null, // Allows infinite lines
          decoration: const InputDecoration(
            hintText: "Write what's on your mind...",
            hintStyle: TextStyle(color: Colors.white54),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}