// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_surface.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DailySurface _$DailySurfaceFromJson(Map<String, dynamic> json) =>
    _DailySurface(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      teachingId: json['teaching_id'] as String,
      surfacedOn: DateTime.parse(json['surfaced_on'] as String),
      surfaceType: $enumDecode(_$SurfaceTypeEnumMap, json['surface_type']),
    );

Map<String, dynamic> _$DailySurfaceToJson(_DailySurface instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'teaching_id': instance.teachingId,
      'surfaced_on': instance.surfacedOn.toIso8601String(),
      'surface_type': _$SurfaceTypeEnumMap[instance.surfaceType]!,
    };

const _$SurfaceTypeEnumMap = {
  SurfaceType.daily: 'daily',
  SurfaceType.guide: 'guide',
  SurfaceType.journey: 'journey',
  SurfaceType.related: 'related',
  SurfaceType.contrast: 'contrast',
};
