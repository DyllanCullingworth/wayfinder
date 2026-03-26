// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guidance_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GuidanceSession _$GuidanceSessionFromJson(Map<String, dynamic> json) =>
    _GuidanceSession(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      selectedMood: json['selected_mood'] as String,
      selectedTone: json['selected_tone'] as String?,
      selectedDepth: $enumDecodeNullable(
        _$PreferredDepthEnumMap,
        json['selected_depth'],
      ),
      returnedTeachingId: json['returned_teaching_id'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$GuidanceSessionToJson(_GuidanceSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'selected_mood': instance.selectedMood,
      'selected_tone': instance.selectedTone,
      'selected_depth': _$PreferredDepthEnumMap[instance.selectedDepth],
      'returned_teaching_id': instance.returnedTeachingId,
      'created_at': instance.createdAt?.toIso8601String(),
    };

const _$PreferredDepthEnumMap = {
  PreferredDepth.quick: 'quick',
  PreferredDepth.balanced: 'balanced',
  PreferredDepth.deep: 'deep',
};
