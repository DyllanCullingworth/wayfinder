import 'package:freezed_annotation/freezed_annotation.dart';

import 'teaching.dart';

part 'teaching_bundle.freezed.dart';
part 'teaching_bundle.g.dart';

@freezed
abstract class TeachingBundle with _$TeachingBundle {
  @JsonSerializable(explicitToJson: true)
  const factory TeachingBundle({
    required Teaching primary,
    Teaching? related,
    Teaching? contrast,
  }) = _TeachingBundle;

  factory TeachingBundle.fromJson(Map<String, dynamic> json) =>
      _$TeachingBundleFromJson(json);
}
