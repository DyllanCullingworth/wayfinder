// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journey_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JourneyStep _$JourneyStepFromJson(Map<String, dynamic> json) => _JourneyStep(
  id: json['id'] as String,
  journeyId: json['journey_id'] as String,
  teachingId: json['teaching_id'] as String,
  stepNumber: (json['step_number'] as num).toInt(),
  stepTitle: json['step_title'] as String?,
  prompt: json['prompt'] as String?,
  teaching: json['teaching'] == null
      ? null
      : Teaching.fromJson(json['teaching'] as Map<String, dynamic>),
);

Map<String, dynamic> _$JourneyStepToJson(_JourneyStep instance) =>
    <String, dynamic>{
      'id': instance.id,
      'journey_id': instance.journeyId,
      'teaching_id': instance.teachingId,
      'step_number': instance.stepNumber,
      'step_title': instance.stepTitle,
      'prompt': instance.prompt,
      'teaching': instance.teaching?.toJson(),
    };
