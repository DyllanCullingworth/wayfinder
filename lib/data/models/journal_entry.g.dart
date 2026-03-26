// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JournalEntry _$JournalEntryFromJson(Map<String, dynamic> json) =>
    _JournalEntry(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      teachingId: json['teaching_id'] as String?,
      prompt: json['prompt'] as String?,
      body: json['body'] as String,
      mood: json['mood'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      teaching: json['teaching'] == null
          ? null
          : Teaching.fromJson(json['teaching'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$JournalEntryToJson(_JournalEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'teaching_id': instance.teachingId,
      'prompt': instance.prompt,
      'body': instance.body,
      'mood': instance.mood,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'teaching': instance.teaching?.toJson(),
    };
