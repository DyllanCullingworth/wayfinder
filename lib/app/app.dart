import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/providers/app_providers.dart';
import 'theme/app_theme.dart';

class WayfinderApp extends ConsumerWidget {
  const WayfinderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Wayfinder',
      theme: AppTheme.light(),
      routerConfig: router,
    );
  }
}
