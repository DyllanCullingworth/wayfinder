import 'package:freezed_annotation/freezed_annotation.dart';

import 'teaching.dart';

part 'journey_step.freezed.dart';
part 'journey_step.g.dart';

@freezed
abstract class JourneyStep with _$JourneyStep {
  @JsonSerializable(explicitToJson: true)
  const factory JourneyStep({
    required String id,
    @JsonKey(name: 'journey_id') required String journeyId,
    @JsonKey(name: 'teaching_id') required String teachingId,
    @JsonKey(name: 'step_number') required int stepNumber,
    @JsonKey(name: 'step_title') String? stepTitle,
    String? prompt,
    Teaching? teaching,
  }) = _JourneyStep;

  factory JourneyStep.fromJson(Map<String, dynamic> json) =>
      _$JourneyStepFromJson(json);
}
