import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'teaching.dart';

part 'teaching_relationship.freezed.dart';
part 'teaching_relationship.g.dart';

@freezed
abstract class TeachingRelationship with _$TeachingRelationship {
  @JsonSerializable(explicitToJson: true)
  const factory TeachingRelationship({
    required String id,
    @JsonKey(name: 'from_teaching_id') required String fromTeachingId,
    @JsonKey(name: 'to_teaching_id') required String toTeachingId,
    @JsonKey(name: 'relationship_type')
    required RelationshipType relationshipType,
    @JsonKey(name: 'sort_order') @Default(0) int sortOrder,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    Teaching? teaching,
  }) = _TeachingRelationship;

  factory TeachingRelationship.fromJson(Map<String, dynamic> json) =>
      _$TeachingRelationshipFromJson(json);
}
