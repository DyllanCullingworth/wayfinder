import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/providers/app_providers.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  String _focus = AppConstants.onboardingFocusOptions.first;
  String _tone = AppConstants.toneTags.first;
  String _depth = AppConstants.depthOptions[1];
  bool _saving = false;

  Future<void> _submit() async {
    final userId = await ref.read(currentUserIdProvider.future);
    if (userId == null) {
      return;
    }
    setState(() => _saving = true);
    await ref.read(preferencesRepositoryProvider).completeOnboarding(
          userId: userId,
          preferredTone: _tone,
          preferredFocus: _focus,
          preferredDepth: _depth,
        );
    ref.invalidate(bootstrapProvider);
    ref.invalidate(userPreferencesProvider);
    if (mounted) {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text(
                'A steadier starting point.',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 12),
              Text(
                'Pick the guidance style you want most. You can change this later.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(
                      title: 'What do you want more of?',
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: AppConstants.onboardingFocusOptions
                          .map(
                            (option) => ChoiceChip(
                              selected: _focus == option,
                              label: Text(option),
                              onSelected: (_) => setState(() => _focus = option),
                            ),
                          )
                          .toList(growable: false),
                    ),
                    const SizedBox(height: 24),
                    const SectionHeader(title: 'Preferred tone'),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: ['gentle', 'direct', 'spacious', 'practical']
                          .map(
                            (option) => ChoiceChip(
                              selected: _tone == option,
                              label: Text(option),
                              onSelected: (_) => setState(() => _tone = option),
                            ),
                          )
                          .toList(growable: false),
                    ),
                    const SizedBox(height: 24),
                    const SectionHeader(title: 'Preferred depth'),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: AppConstants.depthOptions
                          .map(
                            (option) => ChoiceChip(
                              selected: _depth == option,
                              label: Text(option),
                              onSelected: (_) => setState(() => _depth = option),
                            ),
                          )
                          .toList(growable: false),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saving ? null : _submit,
                child: Text(_saving ? 'Saving...' : 'Begin'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
