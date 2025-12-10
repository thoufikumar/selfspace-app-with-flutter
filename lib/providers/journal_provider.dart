import 'package:flutter/material.dart';
import 'package:selfspace/models/mood_log.dart';

class JournalProvider with ChangeNotifier {
  final List<MoodLog> _logs = [];
  List<MoodLog> get logs => _logs;

  Future<void> addLog(MoodLog log) async {
    _logs.insert(0, log);
    notifyListeners();
  }

  // --- MODIFICATION: New method to add a note ---
  void addNoteToLatestLog(String note) {
    if (_logs.isNotEmpty) {
      _logs.first.note = note;
      print("Note added to log: ${_logs.first.mood}");
      notifyListeners(); // Notify listeners that the log has been updated
    }
  }
}