import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

DateTime _utcDateTime(String value) => DateTime.parse(value).toUtc();
String _utcJson(DateTime value) => value.toUtc().toIso8601String();
DateTime? _optionalDateTime(String? value) =>
    value == null ? null : _utcDateTime(value);
String? _optionalJson(DateTime? value) =>
    value == null ? null : _utcJson(value);

/// Matches ExperienceSerializer; server metadata is never sent as form input.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.startedAt,
    this.endedAt,
    this.thumbnail,
    this.descriptionPoints = const [],
    this.categoryLabel = '',
    this.isOngoing = true,
    this.starCount = 0,
    this.isStarred = false,
  });

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String description;
  final String category;
  final String? thumbnail;
  @JsonKey(fromJson: _utcDateTime, toJson: _utcJson)
  final DateTime startedAt;
  @JsonKey(fromJson: _optionalDateTime, toJson: _optionalJson)
  final DateTime? endedAt;
  @JsonKey(includeToJson: false, defaultValue: <String>[])
  final List<String> descriptionPoints;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryLabel;
  @JsonKey(includeToJson: false, defaultValue: true)
  final bool isOngoing;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);
  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
