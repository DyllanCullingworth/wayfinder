import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wayfinder/app/app.dart';
import 'package:wayfinder/core/services/app_config.dart';
import 'package:wayfinder/data/providers/app_providers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app boots into onboarding in local preview mode', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(
            const AppConfig(
              supabaseUrl: '',
              supabaseAnonKey: '',
            ),
          ),
        ],
        child: const WayfinderApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('A steadier starting point.'), findsOneWidget);
  });
}
