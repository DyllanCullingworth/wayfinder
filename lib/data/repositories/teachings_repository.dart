import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/local_cache_service.dart';
import '../models/catalog_snapshot.dart';
import '../models/enums.dart';
import '../models/journey.dart';
import '../models/journey_step.dart';
import '../models/source.dart';
import '../models/tag.dart';
import '../models/teaching.dart';
import '../models/teaching_relationship.dart';

class TeachingsRepository {
  TeachingsRepository(
    this._client,
    this._cache,
  );

  final SupabaseClient? _client;
  final LocalCacheService _cache;

  static const _catalogCacheKey = 'catalog_snapshot';

  Future<CatalogSnapshot> fetchCatalog() async {
    if (_client != null) {
      try {
        final catalog = await _fetchCatalogFromSupabase();
        await _cache.writeJson(_catalogCacheKey, _catalogToJson(catalog));
        return catalog;
      } catch (_) {
        // Fall through to cached or bundled content.
      }
    }

    final cached = await _cache.readJson(_catalogCacheKey);
    if (cached != null) {
      return _catalogFromSeedJson(cached);
    }

    final rawSeed =
        await rootBundle.loadString('supabase/content/seed_content.json');
    final json = jsonDecode(rawSeed) as Map<String, dynamic>;
    return _catalogFromSeedJson(json);
  }

  Future<Teaching?> fetchTeachingBySlug(String slug) async {
    final catalog = await fetchCatalog();
    return catalog.teachingBySlug(slug);
  }

  Future<void> recordTeachingView({
    required String userId,
    required String teachingId,
    required ViewContext context,
  }) async {
    if (_client != null) {
      await _client.from('teaching_views').insert({
        'user_id': userId,
        'teaching_id': teachingId,
        'view_context': context.name,
      });
      return;
    }

    final existing = await _cache.readJsonList('teaching_views');
    existing.add({
      'id': 'view:${existing.length + 1}',
      'user_id': userId,
      'teaching_id': teachingId,
      'view_context': context.name,
      'created_at': DateTime.now().toIso8601String(),
    });
    await _cache.writeJsonList('teaching_views', existing);
  }

  Future<CatalogSnapshot> _fetchCatalogFromSupabase() async {
    final client = _client!;
    final sourceRows = List<Map<String, dynamic>>.from(
      (await client.from('sources').select()) as List<dynamic>,
    );
    final tagRows = List<Map<String, dynamic>>.from(
      (await client.from('tags').select()) as List<dynamic>,
    );
    final teachingRows = List<Map<String, dynamic>>.from(
      (await client
          .from('teachings')
          .select()
          .eq('is_active', true)) as List<dynamic>,
    );
    final teachingTagRows = List<Map<String, dynamic>>.from(
      (await client
          .from('teaching_tags')
          .select('teaching_id, tag_id')) as List<dynamic>,
    );
    final relationshipRows = List<Map<String, dynamic>>.from(
      (await client.from('teaching_relationships').select()) as List<dynamic>,
    );
    final journeyRows = List<Map<String, dynamic>>.from(
      (await client
          .from('journeys')
          .select()
          .eq('is_active', true)) as List<dynamic>,
    );
    final journeyStepRows = List<Map<String, dynamic>>.from(
      (await client.from('journey_teachings').select()) as List<dynamic>,
    );

    final sources = sourceRows.map(Source.fromJson).toList(growable: false);
    final tags = tagRows.map(Tag.fromJson).toList(growable: false);
    final sourceById = {for (final source in sources) source.id: source};
    final tagById = {for (final tag in tags) tag.id: tag};

    final tagsByTeachingId = <String, List<Tag>>{};
    for (final row in teachingTagRows) {
      final teachingId = row['teaching_id'] as String;
      final tagId = row['tag_id'] as String;
      final tag = tagById[tagId];
      if (tag != null) {
        tagsByTeachingId.putIfAbsent(teachingId, () => []).add(tag);
      }
    }

    final teachings = teachingRows
        .map(
          (row) => Teaching.fromSupabaseRow(
            row,
            source: sourceById[row['source_id'] as String],
            tags: tagsByTeachingId[row['id'] as String] ?? const [],
          ),
        )
        .toList(growable: false);
    final teachingById = {for (final teaching in teachings) teaching.id: teaching};

    final relationships = relationshipRows
        .map(
          (row) => TeachingRelationship.fromJson({
            ...row,
            'teaching': teachingById[row['to_teaching_id'] as String]?.toJson(),
          }),
        )
        .toList(growable: false);

    final journeys = journeyRows
        .map(Journey.fromJson)
        .map(
          (journey) => journey.copyWith(
            stepCount: journeyStepRows
                .where((row) => row['journey_id'] == journey.id)
                .length,
          ),
        )
        .toList(growable: false);

    final journeySteps = journeyStepRows
        .map(
          (row) => JourneyStep.fromJson({
            ...row,
            'teaching': teachingById[row['teaching_id'] as String]?.toJson(),
          }),
        )
        .toList(growable: false);

    return CatalogSnapshot(
      sources: sources,
      tags: tags,
      teachings: teachings,
      relationships: relationships,
      journeys: journeys,
      journeySteps: journeySteps,
    );
  }

  CatalogSnapshot _catalogFromSeedJson(Map<String, dynamic> json) {
    final sourceRows = List<Map<String, dynamic>>.from(
      json['sources'] as List<dynamic>? ?? const [],
    );
    final tagRows = List<Map<String, dynamic>>.from(
      json['tags'] as List<dynamic>? ?? const [],
    );
    final teachingRows = List<Map<String, dynamic>>.from(
      json['teachings'] as List<dynamic>? ?? const [],
    );
    final relationshipRows = List<Map<String, dynamic>>.from(
      json['relationships'] as List<dynamic>? ?? const [],
    );
    final journeyRows = List<Map<String, dynamic>>.from(
      json['journeys'] as List<dynamic>? ?? const [],
    );
    final journeyStepRows = List<Map<String, dynamic>>.from(
      json['journey_steps'] as List<dynamic>? ?? const [],
    );

    final sources = sourceRows
        .map(
          (row) => Source.fromJson({
            'id': row['id'] ?? _localId('source', row['slug'] as String),
            ...row,
          }),
        )
        .toList(growable: false);
    final tags = tagRows
        .map(
          (row) => Tag.fromJson({
            'id': row['id'] ?? _localId('tag', row['name'] as String),
            ...row,
          }),
        )
        .toList(growable: false);
    final sourceById = {for (final source in sources) source.id: source};
    final sourceBySlug = {for (final source in sources) source.slug: source};
    final tagById = {for (final tag in tags) tag.id: tag};
    final tagByName = {for (final tag in tags) tag.name.toLowerCase(): tag};

    final teachings = teachingRows.map((row) {
      if (row.containsKey('source_slug')) {
        final sourceSlug = row['source_slug'] as String;
        final tagNames =
            List<String>.from(row['tag_names'] as List<dynamic>? ?? const []);
        return Teaching.fromSupabaseRow(
          {
            'id': row['id'] ?? _localId('teaching', row['slug'] as String),
            'source_id': row['source_id'] ?? _localId('source', sourceSlug),
            'slug': row['slug'],
            'title': row['title'],
            'content': row['content'],
            'content_type': row['content_type'],
            'interpretation': row['interpretation'],
            'reflection_question': row['reflection_question'],
            'practice_prompt': row['practice_prompt'],
            'length_label': row['length_label'],
            'difficulty_level': row['difficulty_level'],
            'is_active': row['is_active'] ?? true,
            'public_domain_confidence':
                row['public_domain_confidence'] ?? 'high',
          },
          source: sourceBySlug[sourceSlug],
          tags: tagNames
              .map((tagName) => tagByName[tagName.toLowerCase()])
              .whereType<Tag>()
              .toList(growable: false),
        );
      }

      final parsed = Teaching.fromJson(row);
      final resolvedSource = parsed.source ?? sourceById[parsed.sourceId];
      final resolvedTags = parsed.tags.isNotEmpty
          ? parsed.tags
          : List<Map<String, dynamic>>.from(
                  row['tags'] as List<dynamic>? ?? const [],
                )
              .map(Tag.fromJson)
              .map((tag) => tagById[tag.id] ?? tagByName[tag.name.toLowerCase()] ?? tag)
              .toList(growable: false);
      return parsed.copyWith(
        source: resolvedSource,
        tags: resolvedTags,
      );
    }).toList(growable: false);

    final teachingBySlug = {for (final teaching in teachings) teaching.slug: teaching};
    final teachingById = {for (final teaching in teachings) teaching.id: teaching};
    final journeys = journeyRows
        .map(
          (row) => Journey.fromJson({
            'id': row['id'] ?? _localId('journey', row['slug'] as String),
            ...row,
            'stepCount': row['stepCount'] ??
                journeyStepRows.where((step) {
                  if (step.containsKey('journey_slug')) {
                    return step['journey_slug'] == row['slug'];
                  }
                  return step['journey_id'] == row['id'];
                }).length,
          }),
        )
        .toList(growable: false);

    final relationships = relationshipRows
        .map(
          (row) => TeachingRelationship.fromJson({
            if (row.containsKey('from_slug'))
              'id': row['id'] ??
                  _localId(
                    'relationship',
                    '${row['from_slug']}:${row['to_slug']}:${row['relationship_type']}',
                  ),
            if (row.containsKey('from_slug'))
              'from_teaching_id':
                  teachingBySlug[row['from_slug'] as String]?.id ?? '',
            if (row.containsKey('to_slug'))
              'to_teaching_id':
                  teachingBySlug[row['to_slug'] as String]?.id ?? '',
            if (row.containsKey('from_slug'))
              'teaching': teachingBySlug[row['to_slug'] as String]?.toJson(),
            ...row,
            if (row.containsKey('to_teaching_id') && !row.containsKey('teaching'))
              'teaching': teachingById[row['to_teaching_id'] as String]?.toJson(),
          }),
        )
        .where((relationship) => relationship.fromTeachingId.isNotEmpty)
        .toList(growable: false);

    final journeyBySlug = {for (final journey in journeys) journey.slug: journey};
    final journeySteps = journeyStepRows
        .map(
          (row) => JourneyStep.fromJson({
            if (row.containsKey('journey_slug'))
              'id': row['id'] ??
                  _localId(
                    'journey_step',
                    '${row['journey_slug']}:${row['step_number']}',
                  ),
            if (row.containsKey('journey_slug'))
              'journey_id':
                  journeyBySlug[row['journey_slug'] as String]?.id ?? '',
            if (row.containsKey('teaching_slug'))
              'teaching_id':
                  teachingBySlug[row['teaching_slug'] as String]?.id ?? '',
            if (row.containsKey('teaching_slug'))
              'teaching':
                  teachingBySlug[row['teaching_slug'] as String]?.toJson(),
            ...row,
            if (row.containsKey('teaching_id') && !row.containsKey('teaching'))
              'teaching': teachingById[row['teaching_id'] as String]?.toJson(),
          }),
        )
        .where((step) => step.journeyId.isNotEmpty && step.teachingId.isNotEmpty)
        .toList(growable: false);

    return CatalogSnapshot(
      sources: sources,
      tags: tags,
      teachings: teachings,
      relationships: relationships,
      journeys: journeys,
      journeySteps: journeySteps,
    );
  }

  Map<String, dynamic> _catalogToJson(CatalogSnapshot catalog) {
    return {
      'sources': catalog.sources.map((source) => source.toJson()).toList(),
      'tags': catalog.tags.map((tag) => tag.toJson()).toList(),
      'teachings': catalog.teachings
          .map(
            (teaching) => {
              'id': teaching.id,
              'source_id': teaching.sourceId,
              'source_slug': teaching.source?.slug,
              'slug': teaching.slug,
              'title': teaching.title,
              'content': teaching.content,
              'content_type': teaching.contentType.name,
              'interpretation': teaching.interpretation,
              'reflection_question': teaching.reflectionQuestion,
              'practice_prompt': teaching.practicePrompt,
              'length_label': teaching.lengthLabel.name,
              'difficulty_level': teaching.difficultyLevel.name,
              'is_active': teaching.isActive,
              'public_domain_confidence': teaching.publicDomainConfidence,
              'tag_names': teaching.tags.map((tag) => tag.name).toList(),
            },
          )
          .toList(),
      'relationships': catalog.relationships
          .map(
            (relationship) => {
              'id': relationship.id,
              'from_slug': catalog.teachingsById[relationship.fromTeachingId]?.slug,
              'to_slug': catalog.teachingsById[relationship.toTeachingId]?.slug,
              'relationship_type': _relationshipTypeValue(
                relationship.relationshipType,
              ),
              'sort_order': relationship.sortOrder,
            },
          )
          .toList(),
      'journeys': catalog.journeys
          .map(
            (journey) => {
              'id': journey.id,
              'slug': journey.slug,
              'title': journey.title,
              'description': journey.description,
              'theme_focus': journey.themeFocus,
              'estimated_minutes': journey.estimatedMinutes,
              'is_active': journey.isActive,
            },
          )
          .toList(),
      'journey_steps': catalog.journeySteps
          .map(
            (step) => {
              'id': step.id,
              'journey_slug': catalog.journeysById[step.journeyId]?.slug,
              'teaching_slug': catalog.teachingsById[step.teachingId]?.slug,
              'step_number': step.stepNumber,
              'step_title': step.stepTitle,
              'prompt': step.prompt,
            },
          )
          .toList(),
    };
  }

  String _localId(String kind, String value) {
    final normalized =
        value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-');
    return '$kind:$normalized';
  }

  String _relationshipTypeValue(RelationshipType type) {
    switch (type) {
      case RelationshipType.related:
        return 'related';
      case RelationshipType.contrast:
        return 'contrast';
      case RelationshipType.deeper:
        return 'deeper';
      case RelationshipType.sameTheme:
        return 'same_theme';
      case RelationshipType.sameMood:
        return 'same_mood';
    }
  }
}
