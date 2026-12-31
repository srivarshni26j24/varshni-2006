import 'package:benivo/app.dart';
import 'package:benivo/providers/bookmark_provider.dart';
import 'package:benivo/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('BENIVO shell renders bottom navigation and switches tabs', (tester) async {
    await tester.pumpWidget(const BenivoApp());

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

  testWidgets('Scheme detail navigation and bookmark toggle work', (tester) async {
    await tester.pumpWidget(const BenivoApp());

    await tester.tap(find.text('Schemes'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Higher Education Merit Scholarship (Sample)'));
    await tester.pumpAndSettle();

    expect(find.text('Scheme Details'), findsOneWidget);
    expect(find.text('Eligibility'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Required documents'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Required documents'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.bookmark_border));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.bookmark), findsOneWidget);
  });

  testWidgets('Settings screen toggles theme mode', (tester) async {
    await tester.pumpWidget(const BenivoApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Appearance'), findsOneWidget);
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  test('BookmarkProvider toggles saved items and step completion', () async {
    final provider = BookmarkProvider();
    expect(provider.totalSavedCount, 0);

    await provider.toggleScheme('scheme-1');
    await provider.toggleService('service-1');
    expect(provider.isSchemeSaved('scheme-1'), isTrue);
    expect(provider.isServiceSaved('service-1'), isTrue);
    expect(provider.totalSavedCount, 2);

    await provider.toggleStep('scheme-1', 0);
    expect(provider.isStepCompleted('scheme-1', 0), isTrue);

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
