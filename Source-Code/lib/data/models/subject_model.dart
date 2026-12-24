import 'package:equatable/equatable.dart';

/// Represents an academic subject or course tracked in SCORELY.
class SubjectModel extends Equatable {
  const SubjectModel({
    required this.id,
    required this.name,
    required this.code,
    this.credits = 3.0,
    this.colorValue = 0xFF4F46E5,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String code;
  final double credits;
  final int colorValue;
  final DateTime createdAt;

  SubjectModel copyWith({
    String? id,
    String? name,
    String? code,
    double? credits,
    int? colorValue,
    DateTime? createdAt,
  }) {
    return SubjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      credits: credits ?? this.credits,
      colorValue: colorValue ?? this.colorValue,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'code': code,
        'credits': credits,
        'colorValue': colorValue,
        'createdAt': createdAt.toIso8601String(),
      };

  factory SubjectModel.fromJson(Map<String, dynamic> json) => SubjectModel(
        id: json['id'] as String,
        name: json['name'] as String,
        code: json['code'] as String? ?? '',
        credits: (json['credits'] as num?)?.toDouble() ?? 3.0,
        colorValue: json['colorValue'] as int? ?? 0xFF4F46E5,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  @override
  List<Object?> get props => [id, name, code, credits, colorValue, createdAt];
}
