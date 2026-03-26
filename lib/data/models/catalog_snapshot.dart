import 'enums.dart';
import 'journey.dart';
import 'journey_step.dart';
import 'source.dart';
import 'tag.dart';
import 'teaching.dart';
import 'teaching_relationship.dart';

class CatalogSnapshot {
  const CatalogSnapshot({
    this.sources = const [],
    this.tags = const [],
    this.teachings = const [],
    this.relationships = const [],
    this.journeys = const [],
    this.journeySteps = const [],
  });

  final List<Source> sources;
  final List<Tag> tags;
  final List<Teaching> teachings;
  final List<TeachingRelationship> relationships;
  final List<Journey> journeys;
  final List<JourneyStep> journeySteps;

  bool get isEmpty => teachings.isEmpty;

  Map<String, Teaching> get teachingsById => {
        for (final teaching in teachings) teaching.id: teaching,
      };

  Map<String, Teaching> get teachingsBySlug => {
        for (final teaching in teachings) teaching.slug: teaching,
      };

  Map<String, Journey> get journeysById => {
        for (final journey in journeys) journey.id: journey,
      };

  Map<String, Journey> get journeysBySlug => {
        for (final journey in journeys) journey.slug: journey,
      };

  List<Tag> tagsForType(TagType tagType) =>
      tags.where((tag) => tag.tagType == tagType).toList(growable: false);

  List<JourneyStep> stepsForJourney(String journeyId) => journeySteps
      .where((step) => step.journeyId == journeyId)
      .toList(growable: false)
    ..sort((left, right) => left.stepNumber.compareTo(right.stepNumber));

  List<TeachingRelationship> relationshipsFrom(
    String teachingId, {
    RelationshipType? type,
  }) {
    return relationships
        .where(
          (relationship) =>
              relationship.fromTeachingId == teachingId &&
              (type == null || relationship.relationshipType == type),
        )
        .toList(growable: false)
      ..sort((left, right) => left.sortOrder.compareTo(right.sortOrder));
  }

  Teaching? teachingBySlug(String slug) => teachingsBySlug[slug];
}
