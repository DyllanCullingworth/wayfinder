// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teaching_bundle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeachingBundle _$TeachingBundleFromJson(Map<String, dynamic> json) =>
    _TeachingBundle(
      primary: Teaching.fromJson(json['primary'] as Map<String, dynamic>),
      related: json['related'] == null
          ? null
          : Teaching.fromJson(json['related'] as Map<String, dynamic>),
      contrast: json['contrast'] == null
          ? null
          : Teaching.fromJson(json['contrast'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TeachingBundleToJson(_TeachingBundle instance) =>
    <String, dynamic>{
      'primary': instance.primary.toJson(),
      'related': instance.related?.toJson(),
      'contrast': instance.contrast?.toJson(),
    };
