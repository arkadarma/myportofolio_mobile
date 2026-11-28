import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, checked: true)
class Education {
  const Education({
    this.id,
    required this.institution,
    required this.level,
    required this.major,
    required this.startYear,
    this.graduationYear,
    this.isOngoing = false,
    this.description,
  });

  factory Education.fromJson(Map<String, Object?> json) =>
      _$EducationFromJson(json);

  static const levels = ['SMA/SMK', 'Diploma', 'S1', 'S2', 'S3'];

  @JsonKey(includeToJson: false)
  final String? id;
  final String institution;
  final String level;
  final String major;
  final int startYear;
  final int? graduationYear;
  @JsonKey(defaultValue: false)
  final bool isOngoing;
  final String? description;

  Map<String, Object?> toJson() => _$EducationToJson(this);
}
