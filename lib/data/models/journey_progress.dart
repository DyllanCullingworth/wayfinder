import 'package:freezed_annotation/freezed_annotation.dart';

part 'journey_progress.freezed.dart';
part 'journey_progress.g.dart';

@freezed
abstract class JourneyProgress with _$JourneyProgress {
  const factory JourneyProgress({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'journey_id') required String journeyId,
    @JsonKey(name: 'current_step') @Default(1) int currentStep,
    @JsonKey(name: 'completed_step_count') @Default(0) int completedStepCount,
    @JsonKey(name: 'last_teaching_id') String? lastTeachingId,
    @JsonKey(name: 'started_at') DateTime? startedAt,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _JourneyProgress;

  factory JourneyProgress.fromJson(Map<String, dynamic> json) =>
      _$JourneyProgressFromJson(json);
}
