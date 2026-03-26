// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_teaching.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavedTeaching _$SavedTeachingFromJson(Map<String, dynamic> json) =>
    _SavedTeaching(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      teachingId: json['teaching_id'] as String,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      teaching: json['teaching'] == null
          ? null
          : Teaching.fromJson(json['teaching'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SavedTeachingToJson(_SavedTeaching instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'teaching_id': instance.teachingId,
      'created_at': instance.createdAt?.toIso8601String(),
      'teaching': instance.teaching?.toJson(),
    };
