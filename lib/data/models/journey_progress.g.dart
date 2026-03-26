// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journey_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JourneyProgress _$JourneyProgressFromJson(Map<String, dynamic> json) =>
    _JourneyProgress(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      journeyId: json['journey_id'] as String,
      currentStep: (json['current_step'] as num?)?.toInt() ?? 1,
      completedStepCount: (json['completed_step_count'] as num?)?.toInt() ?? 0,
      lastTeachingId: json['last_teaching_id'] as String?,
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$JourneyProgressToJson(_JourneyProgress instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'journey_id': instance.journeyId,
      'current_step': instance.currentStep,
      'completed_step_count': instance.completedStepCount,
      'last_teaching_id': instance.lastTeachingId,
      'started_at': instance.startedAt?.toIso8601String(),
      'completed_at': instance.completedAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
