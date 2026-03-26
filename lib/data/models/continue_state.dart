import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'journey_progress.dart';
import 'teaching.dart';

part 'continue_state.freezed.dart';
part 'continue_state.g.dart';

@freezed
abstract class ContinueState with _$ContinueState {
  @JsonSerializable(explicitToJson: true)
  const factory ContinueState({
    required ContinueStateType type,
    required String title,
    required String subtitle,
    String? route,
    Teaching? teaching,
    JourneyProgress? journeyProgress,
  }) = _ContinueState;

  factory ContinueState.fromJson(Map<String, dynamic> json) =>
      _$ContinueStateFromJson(json);
}
