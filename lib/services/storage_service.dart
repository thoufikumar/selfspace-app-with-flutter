// lib/services/storage_service.dart

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mood_log.dart';

class StorageService {
  static const String _logsKey = 'mood_logs';

  // Save a new mood log
  static Future<void> addMoodLog(MoodLog log) async {
    final prefs = await SharedPreferences.getInstance();
    final List<MoodLog> logs = await getMoodLogs();
    logs.add(log);
    
    // Convert the list of MoodLog objects to a list of JSON strings
    final List<String> stringLogs = logs.map((log) => jsonEncode(log.toJson())).toList();
    
    await prefs.setStringList(_logsKey, stringLogs);
  }

  // Retrieve all mood logs
  static Future<List<MoodLog>> getMoodLogs() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? stringLogs = prefs.getStringList(_logsKey);

    if (stringLogs == null) {
      return [];
    }

    // Convert the list of JSON strings back to a list of MoodLog objects
    return stringLogs.map((log) => MoodLog.fromJson(jsonDecode(log))).toList();
  }
}