import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wayfinder/core/services/local_cache_service.dart';
import 'package:wayfinder/data/repositories/teachings_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('cached catalog in normalized app shape can be reloaded offline', () async {
    SharedPreferences.setMockInitialValues({
      'catalog_snapshot': '''
{
  "sources": [
    {
      "id": "source:stoic",
      "slug": "stoic",
      "name": "Stoic Source"
    }
  ],
  "tags": [
    {
      "id": "tag:clarity",
      "name": "clarity",
      "tag_type": "theme"
    }
  ],
  "teachings": [
    {
      "id": "teaching:steady",
      "source_id": "source:stoic",
      "slug": "steady",
      "content": "Stay steady.",
      "content_type": "quote",
      "interpretation": "Hold the center.",
      "reflection_question": "What steadies you?",
      "practice_prompt": "Take one breath.",
      "length_label": "short",
      "difficulty_level": "gentle",
      "is_active": true,
      "public_domain_confidence": "high",
      "source": {
        "id": "source:stoic",
        "slug": "stoic",
        "name": "Stoic Source"
      },
      "tags": [
        {
          "id": "tag:clarity",
          "name": "clarity",
          "tag_type": "theme"
        }
      ]
    }
  ],
  "relationships": [],
  "journeys": [],
  "journey_steps": []
}
'''
    });

    final repository = TeachingsRepository(
      null,
      LocalCacheService(),
    );

    final catalog = await repository.fetchCatalog();

    expect(catalog.teachings, hasLength(1));
    expect(catalog.teachings.first.slug, 'steady');
    expect(catalog.teachings.first.source?.name, 'Stoic Source');
    expect(catalog.teachings.first.tags.single.name, 'clarity');
  });
}
