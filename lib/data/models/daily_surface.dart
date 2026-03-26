import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'daily_surface.freezed.dart';
part 'daily_surface.g.dart';

@freezed
abstract class DailySurface with _$DailySurface {
  const factory DailySurface({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'teaching_id') required String teachingId,
    @JsonKey(name: 'surfaced_on') required DateTime surfacedOn,
    @JsonKey(name: 'surface_type') required SurfaceType surfaceType,
  }) = _DailySurface;

  factory DailySurface.fromJson(Map<String, dynamic> json) =>
      _$DailySurfaceFromJson(json);
}
