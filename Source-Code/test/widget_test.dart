import 'package:benivo/app.dart';
import 'package:benivo/providers/app_settings_provider.dart';
import 'package:benivo/providers/bookmark_provider.dart';
import 'package:benivo/routes/app_routes.dart';
import 'package:benivo/utils/validators.dart';
import 'package:benivo/widgets/benivo_logo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Splash screen displays brand and auto-navigates to Welcome then Home', (tester) async {
    await tester.pumpWidget(const BenivoApp());

    // Initial splash frame shows logo, brand name, tagline, and loading bar.
    expect(find.byType(BenivoLogo), findsOneWidget);
    expect(find.text('BENIVO'), findsOneWidget);
    expect(find.text('Government services made simple'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    // Advance past the splash timer and transition.
    await tester.pump(const Duration(milliseconds: 2700));
    await tester.pumpAndSettle();

    // Arrives automatically at Welcome screen with both actions.
    expect(find.text('Welcome to BENIVO'), findsOneWidget);
    expect(find.text('Government services made simple'), findsOneWidget);
    expect(find.textContaining('understand government schemes, procedures, and services in simple language'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Explore as Guest'), findsOneWidget);

    // Tapping Get Started opens the 3-step onboarding walkthrough.
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    // Onboarding screen 1: Scheme information
    expect(find.text('Understand Schemes Clearly'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Onboarding screen 2: Procedures & examples
    expect(find.text('Procedures & Real Examples'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Onboarding screen 3: Quizzes -> Continue
    expect(find.text('Test Knowledge with Quizzes'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Schemes'), findsOneWidget);
    expect(find.textContaining('Exploring as Guest'), findsNothing);
  });

  testWidgets('Onboarding Skip jumps directly to Home', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.onboarding));
    await tester.pumpAndSettle();

    expect(find.text('Understand Schemes Clearly'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Schemes'), findsOneWidget);
  });

  testWidgets('Explore as Guest enters Home with guest indicator', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.welcome));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.textContaining('Exploring as Guest'), findsOneWidget);
  });

  testWidgets('BENIVO opens in blue-and-white light theme and navigates smoothly', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.home));

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.light);

    expect(find.text('BENIVO'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Schemes'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);

    await tester.tap(find.text('Schemes'));
    await tester.pumpAndSettle();
    expect(find.text('Government Schemes'), findsOneWidget);

    await tester.tap(find.text('Services'));
    await tester.pumpAndSettle();
    expect(find.text('Service Procedures'), findsOneWidget);

    await tester.tap(find.text('Reference'));
    await tester.pumpAndSettle();
    expect(find.text('Quick Reference'), findsOneWidget);
  });

  testWidgets('Scheme detail navigation, progress, and bookmark toggle work', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.home));

    await tester.tap(find.text('Schemes'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Higher Education Merit Scholarship (Sample)'));
    await tester.pumpAndSettle();

    expect(find.text('Scheme Details'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Who can apply'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Who can apply'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Required documents'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Required documents'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.bookmark_border_rounded));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.bookmark_rounded), findsOneWidget);
  });

  testWidgets('Settings screen toggles theme mode and text size', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.home));

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Display & readability'), findsOneWidget);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);

    await tester.tap(find.text('Large'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Preview:'), findsOneWidget);
  });

  test('AppSettingsProvider changes theme and text scale', () async {
    final provider = AppSettingsProvider();
    expect(provider.themeMode, ThemeMode.light);
    expect(provider.textScale, AppTextScale.standard);

    await provider.setThemeMode(ThemeMode.dark);
    await provider.setTextScale(AppTextScale.large);
    expect(provider.themeMode, ThemeMode.dark);
    expect(provider.textScale, AppTextScale.large);
  });

  test('BookmarkProvider toggles saved items, step counts, and reset', () async {
    final provider = BookmarkProvider();
    expect(provider.totalSavedCount, 0);

    await provider.toggleScheme('scheme-1');
    await provider.toggleService('service-1');
    expect(provider.isSchemeSaved('scheme-1'), isTrue);
    expect(provider.isServiceSaved('service-1'), isTrue);
    expect(provider.totalSavedCount, 2);

    await provider.toggleStep('scheme-1', 0);
    await provider.toggleStep('scheme-1', 2);
    expect(provider.isStepCompleted('scheme-1', 0), isTrue);
    expect(provider.completedStepCount('scheme-1', 4), 2);

    await provider.clearStepsFor('scheme-1');
    expect(provider.completedStepCount('scheme-1', 4), 0);

    await provider.toggleScheme('scheme-1');
    expect(provider.isSchemeSaved('scheme-1'), isFalse);
    expect(provider.totalSavedCount, 1);
  });

  test('Validators normalize queries and validate HTTPS URLs', () {
    expect(Validators.normalizeQuery('  Health Card  '), 'health card');
    expect(Validators.isValidHttpsUrl('https://example.gov/scheme'), isTrue);
    expect(Validators.isValidHttpsUrl('http://example.gov/scheme'), isFalse);
    expect(Validators.isValidHttpsUrl('not-a-url'), isFalse);
  });
}
