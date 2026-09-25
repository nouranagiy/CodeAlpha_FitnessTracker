import 'package:cloud_firestore/cloud_firestore.dart';

class FitnessEntry {
  final String id;
  String exerciseType;
  int duration;
  int calories;
  int steps;
  DateTime date;

  FitnessEntry({
    required this.id,
    required this.exerciseType,
    required this.duration,
    required this.calories,
    required this.steps,
    required this.date,
  });

  Map<String, dynamic> toFirestore() {
    return {
      'exerciseType': exerciseType,
      'duration': duration,
      'calories': calories,
      'steps': steps,
      'date': date.toIso8601String(),
    };
  }

  factory FitnessEntry.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? <String, dynamic>{};
    return FitnessEntry(
      id: doc.id,
      exerciseType: data['exerciseType'] ?? 'Workout',
      duration: (data['duration'] as num?)?.toInt() ?? 0,
      calories: (data['calories'] as num?)?.toInt() ?? 0,
      steps: (data['steps'] as num?)?.toInt() ?? 0,
      date: DateTime.tryParse(data['date'] ?? '') ?? DateTime.now(),
    );
  }
}
