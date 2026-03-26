import 'package:freezed_annotation/freezed_annotation.dart';

import 'teaching.dart';

part 'saved_teaching.freezed.dart';
part 'saved_teaching.g.dart';

@freezed
abstract class SavedTeaching with _$SavedTeaching {
  @JsonSerializable(explicitToJson: true)
  const factory SavedTeaching({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'teaching_id') required String teachingId,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    Teaching? teaching,
  }) = _SavedTeaching;

  factory SavedTeaching.fromJson(Map<String, dynamic> json) =>
      _$SavedTeachingFromJson(json);
}
