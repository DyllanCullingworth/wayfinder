// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'continue_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContinueState _$ContinueStateFromJson(Map<String, dynamic> json) =>
    _ContinueState(
      type: $enumDecode(_$ContinueStateTypeEnumMap, json['type']),
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      route: json['route'] as String?,
      teaching: json['teaching'] == null
          ? null
          : Teaching.fromJson(json['teaching'] as Map<String, dynamic>),
      journeyProgress: json['journeyProgress'] == null
          ? null
          : JourneyProgress.fromJson(
              json['journeyProgress'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ContinueStateToJson(_ContinueState instance) =>
    <String, dynamic>{
      'type': _$ContinueStateTypeEnumMap[instance.type]!,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'route': instance.route,
      'teaching': instance.teaching?.toJson(),
      'journeyProgress': instance.journeyProgress?.toJson(),
    };

const _$ContinueStateTypeEnumMap = {
  ContinueStateType.journal: 'journal',
  ContinueStateType.journey: 'journey',
  ContinueStateType.guide: 'guide',
  ContinueStateType.teaching: 'teaching',
};
