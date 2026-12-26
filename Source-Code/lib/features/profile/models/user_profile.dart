import 'package:equatable/equatable.dart';

/// Persisted local user profile information for SCORELY.
class UserProfile extends Equatable {
  const UserProfile({
    this.name = 'SCORELY Explorer',
    this.region = 'Tamil Nadu, India',
    this.bio = 'Preserving traditional Indian games, stories, and scores.',
  });

  final String name;
  final String region;
  final String bio;

  UserProfile copyWith({
    String? name,
    String? region,
    String? bio,
  }) {
    return UserProfile(
      name: name ?? this.name,
      region: region ?? this.region,
      bio: bio ?? this.bio,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'region': region,
        'bio': bio,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        name: (json['name'] as String?)?.trim().isNotEmpty == true
            ? json['name'] as String
            : 'SCORELY Explorer',
        region: (json['region'] as String?)?.trim().isNotEmpty == true
            ? json['region'] as String
            : 'Tamil Nadu, India',
        bio: (json['bio'] as String?)?.trim().isNotEmpty == true
            ? json['bio'] as String
            : 'Preserving traditional Indian games, stories, and scores.',
      );

  @override
  List<Object?> get props => [name, region, bio];
}

/// Summary record of a completed Traditional Games Quiz attempt.
class QuizAttemptRecord extends Equatable {
  const QuizAttemptRecord({
    required this.marksObtained,
    required this.totalMarks,
    required this.correctCount,
    required this.wrongCount,
    required this.grade,
    required this.verdict,
    required this.playedAt,
  });

  final int marksObtained;
  final int totalMarks;
  final int correctCount;
  final int wrongCount;
  final String grade;
  final String verdict;
  final DateTime playedAt;

  double get percentage =>
      totalMarks > 0 ? (marksObtained / totalMarks) * 100 : 0.0;

  Map<String, dynamic> toJson() => {
        'marksObtained': marksObtained,
        'totalMarks': totalMarks,
        'correctCount': correctCount,
        'wrongCount': wrongCount,
        'grade': grade,
        'verdict': verdict,
        'playedAt': playedAt.toIso8601String(),
      };

  factory QuizAttemptRecord.fromJson(Map<String, dynamic> json) =>
      QuizAttemptRecord(
        marksObtained: json['marksObtained'] as int? ?? 0,
        totalMarks: json['totalMarks'] as int? ?? 12,
        correctCount: json['correctCount'] as int? ?? 0,
        wrongCount: json['wrongCount'] as int? ?? 0,
        grade: json['grade'] as String? ?? 'D',
        verdict: json['verdict'] as String? ?? 'Explorer',
        playedAt: DateTime.tryParse(json['playedAt'] as String? ?? '') ??
            DateTime(2026),
      );

  @override
  List<Object?> get props => [
        marksObtained,
        totalMarks,
        correctCount,
        wrongCount,
        grade,
        verdict,
        playedAt,
      ];
}
