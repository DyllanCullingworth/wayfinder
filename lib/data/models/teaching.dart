import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'source.dart';
import 'tag.dart';

part 'teaching.freezed.dart';
part 'teaching.g.dart';

@freezed
abstract class Teaching with _$Teaching {
  @JsonSerializable(explicitToJson: true)
  const factory Teaching({
    required String id,
    @JsonKey(name: 'source_id') required String sourceId,
    required String slug,
    String? title,
    required String content,
    @JsonKey(name: 'content_type') required ContentType contentType,
    required String interpretation,
    @JsonKey(name: 'reflection_question') required String reflectionQuestion,
    @JsonKey(name: 'practice_prompt') required String practicePrompt,
    @JsonKey(name: 'length_label') required LengthLabel lengthLabel,
    @JsonKey(name: 'difficulty_level') required DifficultyLevel difficultyLevel,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'public_domain_confidence')
    @Default('high')
    String publicDomainConfidence,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    Source? source,
    @Default(<Tag>[]) List<Tag> tags,
  }) = _Teaching;

  factory Teaching.fromJson(Map<String, dynamic> json) =>
      _$TeachingFromJson(json);

  factory Teaching.fromSupabaseRow(
    Map<String, dynamic> row, {
    Source? source,
    List<Tag> tags = const [],
  }) {
    return Teaching.fromJson({
      ...row,
      'source': source?.toJson(),
      'tags': tags.map((tag) => tag.toJson()).toList(),
    });
  }
}
