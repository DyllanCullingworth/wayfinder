import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'guidance_session.freezed.dart';
part 'guidance_session.g.dart';

@freezed
abstract class GuidanceSession with _$GuidanceSession {
  const factory GuidanceSession({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'selected_mood') required String selectedMood,
    @JsonKey(name: 'selected_tone') String? selectedTone,
    @JsonKey(name: 'selected_depth') PreferredDepth? selectedDepth,
    @JsonKey(name: 'returned_teaching_id') String? returnedTeachingId,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _GuidanceSession;

  factory GuidanceSession.fromJson(Map<String, dynamic> json) =>
      _$GuidanceSessionFromJson(json);
}
