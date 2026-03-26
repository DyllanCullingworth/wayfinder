import 'package:json_annotation/json_annotation.dart';

enum ContentType {
  @JsonValue('quote')
  quote,
  @JsonValue('passage')
  passage,
  @JsonValue('story')
  story,
  @JsonValue('koan')
  koan,
  @JsonValue('aphorism')
  aphorism,
}

enum LengthLabel {
  @JsonValue('short')
  short,
  @JsonValue('medium')
  medium,
  @JsonValue('long')
  long,
}

enum DifficultyLevel {
  @JsonValue('gentle')
  gentle,
  @JsonValue('moderate')
  moderate,
  @JsonValue('challenging')
  challenging,
}

enum TagType {
  @JsonValue('theme')
  theme,
  @JsonValue('mood')
  mood,
  @JsonValue('tone')
  tone,
  @JsonValue('practice')
  practice,
  @JsonValue('depth')
  depth,
}

enum RelationshipType {
  @JsonValue('related')
  related,
  @JsonValue('contrast')
  contrast,
  @JsonValue('deeper')
  deeper,
  @JsonValue('same_theme')
  sameTheme,
  @JsonValue('same_mood')
  sameMood,
}

enum PreferredDepth {
  @JsonValue('quick')
  quick,
  @JsonValue('balanced')
  balanced,
  @JsonValue('deep')
  deep,
}

enum SurfaceType {
  @JsonValue('daily')
  daily,
  @JsonValue('guide')
  guide,
  @JsonValue('journey')
  journey,
  @JsonValue('related')
  related,
  @JsonValue('contrast')
  contrast,
}

enum ViewContext {
  @JsonValue('home')
  home,
  @JsonValue('guide')
  guide,
  @JsonValue('explore')
  explore,
  @JsonValue('saved')
  saved,
  @JsonValue('journey')
  journey,
  @JsonValue('detail')
  detail,
}

enum ContinueStateType {
  journal,
  journey,
  guide,
  teaching,
}

extension EnumLabeling on Enum {
  String get displayName {
    final raw = name.replaceAllMapped(
      RegExp(r'([a-z])([A-Z])'),
      (match) => '${match.group(1)} ${match.group(2)}',
    );
    return raw
        .split('_')
        .map((part) => part.isEmpty
            ? part
            : '${part[0].toUpperCase()}${part.substring(1)}')
        .join(' ');
  }
}
