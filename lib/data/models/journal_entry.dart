import 'package:freezed_annotation/freezed_annotation.dart';

import 'teaching.dart';

part 'journal_entry.freezed.dart';
part 'journal_entry.g.dart';

@freezed
abstract class JournalEntry with _$JournalEntry {
  @JsonSerializable(explicitToJson: true)
  const factory JournalEntry({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'teaching_id') String? teachingId,
    String? prompt,
    required String body,
    String? mood,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    Teaching? teaching,
  }) = _JournalEntry;

  factory JournalEntry.fromJson(Map<String, dynamic> json) =>
      _$JournalEntryFromJson(json);
}
