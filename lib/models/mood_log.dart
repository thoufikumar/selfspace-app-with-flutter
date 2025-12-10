class MoodLog {
  final String mood; // e.g., "😄", "😢"
  final List<String> tags; // e.g., ["Work", "Family"]
  final DateTime timestamp;
  String? note; // MODIFICATION: Removed 'final' to make the note editable after creation.

  MoodLog({
    required this.mood,
    required this.tags,
    required this.timestamp,
    this.note,
  });

  // A factory constructor to create a MoodLog from a JSON map
  factory MoodLog.fromJson(Map<String, dynamic> json) {
    return MoodLog(
      mood: json['mood'],
      tags: List<String>.from(json['tags']),
      timestamp: DateTime.parse(json['timestamp']),
      note: json['note'],
    );
  }

  // A method to convert a MoodLog instance to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'mood': mood,
      'tags': tags,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
    };
  }
}