import 'package:freezed_annotation/freezed_annotation.dart';

part 'source.freezed.dart';
part 'source.g.dart';

@freezed
abstract class Source with _$Source {
  const factory Source({
    required String id,
    required String slug,
    required String name,
    String? author,
    @JsonKey(name: 'work_title') String? workTitle,
    String? description,
    String? tradition,
    @JsonKey(name: 'is_public_domain') @Default(true) bool isPublicDomain,
    @JsonKey(name: 'source_url') String? sourceUrl,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Source;

  factory Source.fromJson(Map<String, dynamic> json) => _$SourceFromJson(json);
}
