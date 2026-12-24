import 'package:equatable/equatable.dart';

/// Category of an academic assessment.
enum AssessmentType { quiz, exam, assignment, lab, project }

/// Represents a single quiz, exam, or assignment score entry.
class ScoreEntryModel extends Equatable {
  const ScoreEntryModel({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.type,
    required this.score,
    required this.maxScore,
    this.weight = 1.0,
    required this.date,
    this.notes,
  });

  final String id;
  final String subjectId;
  final String title;
  final AssessmentType type;
  final double score;
  final double maxScore;
  final double weight;
  final DateTime date;
  final String? notes;

  double get percentage => maxScore > 0 ? (score / maxScore) * 100 : 0;

  ScoreEntryModel copyWith({
    String? id,
    String? subjectId,
    String? title,
    AssessmentType? type,
    double? score,
    double? maxScore,
    double? weight,
    DateTime? date,
    String? notes,
  }) {
    return ScoreEntryModel(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      title: title ?? this.title,
      type: type ?? this.type,
      score: score ?? this.score,
      maxScore: maxScore ?? this.maxScore,
      weight: weight ?? this.weight,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'subjectId': subjectId,
        'title': title,
        'type': type.name,
        'score': score,
        'maxScore': maxScore,
        'weight': weight,
        'date': date.toIso8601String(),
        'notes': notes,
      };

  factory ScoreEntryModel.fromJson(Map<String, dynamic> json) => ScoreEntryModel(
        id: json['id'] as String,
        subjectId: json['subjectId'] as String,
        title: json['title'] as String,
        type: AssessmentType.values.firstWhere(
          (e) => e.name == json['type'],
          orElse: () => AssessmentType.quiz,
        ),
        score: (json['score'] as num).toDouble(),
        maxScore: (json['maxScore'] as num).toDouble(),
        weight: (json['weight'] as num?)?.toDouble() ?? 1.0,
        date: DateTime.parse(json['date'] as String),
        notes: json['notes'] as String?,
      );

  @override
  List<Object?> get props => [
        id,
        subjectId,
        title,
        type,
        score,
        maxScore,
        weight,
        date,
        notes,
      ];
}
