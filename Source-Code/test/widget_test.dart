import 'package:benivo/app.dart';
import 'package:benivo/models/quiz_models.dart';
import 'package:benivo/providers/app_settings_provider.dart';
import 'package:benivo/providers/bookmark_provider.dart';
import 'package:benivo/providers/recently_viewed_provider.dart';
import 'package:benivo/routes/app_routes.dart';
import 'package:benivo/services/app_localizations.dart';
import 'package:benivo/services/quiz_data_service.dart';
import 'package:benivo/services/seed_catalog_service.dart';
import 'package:benivo/utils/validators.dart';
import 'package:benivo/widgets/benivo_logo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Splash screen displays brand and auto-navigates to Welcome then Onboarding then Home', (tester) async {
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
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('WELCOME BACK'), findsOneWidget);
  });

  testWidgets('Onboarding Skip jumps directly to Home', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.onboarding));
    await tester.pumpAndSettle();

    expect(find.text('Understand Schemes Clearly'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
  });

  testWidgets('Explore as Guest enters Home with guest indicator', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.welcome));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, Guest!'), findsOneWidget);
    expect(find.text('EXPLORING AS GUEST'), findsOneWidget);
  });

  testWidgets('Home dashboard displays required sections and bottom navigation works', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.home));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.light);

    expect(find.text('BENIVO'), findsOneWidget);
    expect(find.text('Welcome to BENIVO!'), findsOneWidget);
    expect(find.text('Search schemes, topics, or procedures...'), findsOneWidget);
    expect(find.text('Scheme categories'), findsOneWidget);

    final homeScroll = find
        .byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down)
        .first;

    // Scroll through the dashboard until each required section is visible.
    Future<void> scrollTo(Finder target) async {
      for (var i = 0; i < 20 && target.evaluate().isEmpty; i++) {
        await tester.drag(homeScroll, const Offset(0, -250));
        await tester.pumpAndSettle();
      }
      expect(target, findsOneWidget);
    }

    await scrollTo(find.text('Popular topics'));
    await scrollTo(find.text('Recently viewed'));
    await scrollTo(find.text('Step-by-step guidance'));
    await scrollTo(find.text('Quick reference'));

    // Bottom navigation tabs: Home, Explore, Quiz, Profile
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Schemes'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Knowledge Quiz'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('BENIVO Learner'), findsOneWidget);
  });

  testWidgets('Scheme detail records recently viewed and toggles bookmark', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.home));

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Higher Education Merit Scholarship (Sample)'));
    await tester.pumpAndSettle();

    expect(find.text('Scheme Details'), findsOneWidget);
    final detailSections = [
      'Scheme overview',
      'Purpose',
      'Benefits',
      'Eligibility',
      'Required documents',
      'Application process',
      'Official reference links',
    ];
    for (final section in detailSections) {
      await tester.scrollUntilVisible(
        find.text(section),
        220,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(section), findsOneWidget);
    }

    await tester.tap(find.byIcon(Icons.bookmark_border_rounded));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.bookmark_rounded), findsOneWidget);

    // Go back Home and confirm the scheme appears under Recently viewed.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Higher Education Merit Scholarship (Sample)'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Higher Education Merit Scholarship (Sample)'), findsOneWidget);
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

  testWidgets('Bookmarks save favourite schemes, learning guides, and reference materials', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.home));
    await tester.pumpAndSettle();

    // 1. Scroll to Learning hub and save a learning guide
    final homeScroll = find
        .byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down)
        .first;
    final learningLink = find.text('Learning hub');
    for (var i = 0; i < 15 && learningLink.evaluate().isEmpty; i++) {
      await tester.drag(homeScroll, const Offset(0, -250));
      await tester.pumpAndSettle();
    }
    await tester.tap(learningLink);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Save learning guide').first);
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 2. Scroll back to top and open Saved Items
    for (var i = 0; i < 15 && find.byIcon(Icons.bookmarks_outlined).evaluate().isEmpty; i++) {
      await tester.drag(homeScroll, const Offset(0, 250));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byIcon(Icons.bookmarks_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Saved Learning Guides (1)'), findsOneWidget);
    expect(find.text('How Government Schemes Work'), findsOneWidget);

    // Filter to Guides
    await tester.tap(find.widgetWithText(FilterChip, 'Guides'));
    await tester.pumpAndSettle();
    expect(find.text('Saved Learning Guides (1)'), findsOneWidget);
  });

  test('BookmarkProvider toggles saved items, step counts, and reset', () async {
    final provider = BookmarkProvider();
    expect(provider.totalSavedCount, 0);

    await provider.toggleScheme('scheme-1');
    await provider.toggleService('service-1');
    await provider.toggleLearning('learn-1');
    await provider.toggleFaq('faq-1');
    expect(provider.isSchemeSaved('scheme-1'), isTrue);
    expect(provider.isServiceSaved('service-1'), isTrue);
    expect(provider.isLearningSaved('learn-1'), isTrue);
    expect(provider.isFaqSaved('faq-1'), isTrue);
    expect(provider.totalSavedCount, 4);

    await provider.toggleStep('scheme-1', 0);
    await provider.toggleStep('scheme-1', 2);
    expect(provider.isStepCompleted('scheme-1', 0), isTrue);
    expect(provider.completedStepCount('scheme-1', 4), 2);

    await provider.clearStepsFor('scheme-1');
    expect(provider.completedStepCount('scheme-1', 4), 0);

    await provider.toggleScheme('scheme-1');
    await provider.toggleFaq('faq-1');
    expect(provider.isSchemeSaved('scheme-1'), isFalse);
    expect(provider.isFaqSaved('faq-1'), isFalse);
    expect(provider.totalSavedCount, 2);
  });

  test('RecentlyViewedProvider records, deduplicates, and clears items', () async {
    final provider = RecentlyViewedProvider();
    final scheme = SeedCatalogService.schemes.first;
    final service = SeedCatalogService.services.first;

    await provider.recordScheme(scheme);
    await provider.recordService(service);
    expect(provider.items.length, 2);
    expect(provider.items.first.id, service.id);

    await provider.recordScheme(scheme);
    expect(provider.items.length, 2);
    expect(provider.items.first.id, scheme.id);

    await provider.clear();
    expect(provider.items, isEmpty);
  });

  testWidgets('Scheme Categories screen shows all 7 categories and navigates to schemes', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.categories));
    await tester.pumpAndSettle();

    expect(find.text('Scheme Categories'), findsOneWidget);
    final expectedCategories = [
      'Education',
      'Agriculture',
      'Health Care',
      'Employment',
      'Women Empowerment',
      'Housing',
      'Financial Assistance',
    ];
    for (final name in expectedCategories) {
      await tester.scrollUntilVisible(
        find.text(name),
        180,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text(name), findsOneWidget);
    }

    // Tap Agriculture and confirm navigation to filtered schemes screen.
    await tester.scrollUntilVisible(
      find.text('Agriculture'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Agriculture'));
    await tester.pumpAndSettle();

    expect(find.text('2 schemes found'), findsOneWidget);
    expect(find.text('Small Farmer Income Support Guide (Sample)'), findsOneWidget);
    expect(find.textContaining('Benefit:', findRichText: true), findsAtLeastNWidgets(1));
    expect(find.textContaining('Eligibility:', findRichText: true), findsAtLeastNWidgets(1));

    await tester.scrollUntilVisible(
      find.text('Crop Protection Insurance Overview (Sample)'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Crop Protection Insurance Overview (Sample)'), findsOneWidget);

    // Scroll back up to filter chips & sort controls
    final onlineChip = find.widgetWithText(FilterChip, 'Online');
    await tester.scrollUntilVisible(
      onlineChip,
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(onlineChip);
    await tester.pumpAndSettle();
    expect(find.text('1 scheme found'), findsOneWidget);
    expect(find.text('Crop Protection Insurance Overview (Sample)'), findsOneWidget);
    expect(find.text('Small Farmer Income Support Guide (Sample)'), findsNothing);

    // Reset restores both schemes
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(find.text('2 schemes found'), findsOneWidget);

    // Sort by Name (A–Z)
    await tester.tap(find.text('Recommended'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Name (A–Z)'));
    await tester.pumpAndSettle();
    expect(find.text('Name (A–Z)'), findsOneWidget);
  });

  testWidgets('Eligibility Guide displays criteria and simple qualification examples', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.eligibility));
    await tester.pumpAndSettle();

    expect(find.text('Eligibility Guide'), findsOneWidget);
    expect(find.text('Understand who may qualify'), findsOneWidget);

    final criteriaLabels = [
      'Age requirement',
      'Income criteria',
      'Occupation',
      'Location',
      'Other conditions',
      'May qualify',
      'Usually does not qualify',
    ];
    for (final label in criteriaLabels) {
      await tester.scrollUntilVisible(
        find.text(label),
        180,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text(label), findsAtLeastNWidgets(1));
    }
  });

  testWidgets('Step-by-Step Guide shows numbered stages and updates progress', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.guidance));
    await tester.pumpAndSettle();

    expect(find.text('Step-by-Step Guide'), findsOneWidget);
    expect(find.text('Complete Application Journey'), findsOneWidget);
    expect(find.text('0 of 5 steps completed'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);
    expect(find.text('STEP 1'), findsOneWidget);

    await tester.tap(find.byTooltip('Mark step done').first);
    await tester.pumpAndSettle();

    expect(find.text('1 of 5 steps completed'), findsOneWidget);
    expect(find.text('20%'), findsOneWidget);

    // Switch to a specific service procedure guide
    await tester.tap(find.text('Address Update Procedure'));
    await tester.pumpAndSettle();
    expect(find.text('Address Update Procedure (Sample)'), findsNWidgets(2));
  });

  testWidgets('Documents Guide explains why, where, how and tracks readiness', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.documents));
    await tester.pumpAndSettle();

    expect(find.text('Documents Guide'), findsOneWidget);
    expect(find.text('Prepare your documents once'), findsOneWidget);
    expect(find.text('0 of 4 documents ready'), findsOneWidget);
    expect(find.textContaining('Why it is needed:', findRichText: true), findsAtLeastNWidgets(1));
    expect(find.textContaining('Where to obtain it:', findRichText: true), findsAtLeastNWidgets(1));
    expect(find.textContaining('How to prepare:', findRichText: true), findsAtLeastNWidgets(1));

    await tester.tap(find.byTooltip('Mark document ready').first);
    await tester.pumpAndSettle();
    expect(find.text('1 of 4 documents ready'), findsOneWidget);
  });

  testWidgets('Application Guidance toggles Online/Offline and lists verified portals', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.applicationGuidance));
    await tester.pumpAndSettle();

    expect(find.text('Application Guidance'), findsOneWidget);
    expect(find.text('Online application steps'), findsOneWidget);
    expect(find.text('0 of 7 steps completed'), findsOneWidget);

    await tester.tap(find.text('Offline Process'));
    await tester.pumpAndSettle();
    expect(find.text('Offline (in-person) steps'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Verified official portals'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('National Portal of India'), findsOneWidget);
    expect(find.text('https://www.myscheme.gov.in'), findsOneWidget);
  });

  testWidgets('Practical Examples clearly labels fictional cases and demos', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.examples));
    await tester.pumpAndSettle();

    expect(find.text('Practical Examples'), findsOneWidget);
    expect(find.text('FICTIONAL EXAMPLES • LEARNING GUIDE'), findsOneWidget);
    expect(find.text('FICTIONAL EXAMPLE'), findsAtLeastNWidgets(1));

    final exampleScroll = find
        .byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down)
        .first;

    Future<void> scrollTo(Finder target) async {
      for (var i = 0; i < 15 && target.evaluate().isEmpty; i++) {
        await tester.drag(exampleScroll, const Offset(0, -240));
        await tester.pumpAndSettle();
      }
      expect(target, findsAtLeastNWidgets(1));
    }

    await scrollTo(find.text('1. Sample eligibility situation'));
    await scrollTo(find.text('2. Document preparation example'));
    await scrollTo(find.text('3. Application procedure demonstration'));

    // Scroll horizontal CategoryChipBar to Housing and tap it
    final housingChip = find.widgetWithText(FilterChip, 'Housing');
    await tester.scrollUntilVisible(
      housingChip,
      160,
      scrollable: find
          .byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.right)
          .first,
    );
    await tester.ensureVisible(housingChip);
    await tester.pumpAndSettle();
    await tester.tap(housingChip);
    await tester.pumpAndSettle();
    expect(find.text('Checking Eligibility When You Already Own a Home'), findsOneWidget);
  });

  testWidgets('FAQ screen organizes questions by topic and filters by search and chip', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.faq));
    await tester.pumpAndSettle();

    expect(find.text('Frequently Asked Questions'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Eligibility'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Benefits'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Documents'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, 'Documents'));
    await tester.pumpAndSettle();

    expect(find.text('Why should my name match across every document?'), findsOneWidget);
    expect(find.text('How do I know if I qualify for a government scheme?'), findsNothing);

    await tester.tap(find.text('Why should my name match across every document?'));
    await tester.pumpAndSettle();
    expect(find.textContaining('spelling differences'), findsOneWidget);
  });

  testWidgets('Learning Hub displays topics, detail sections, and completion tracking', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.learning));
    await tester.pumpAndSettle();

    expect(find.text('Learning Hub'), findsOneWidget);
    expect(find.text('0 of 5 topics completed'), findsOneWidget);
    expect(find.text('How Government Schemes Work'), findsOneWidget);

    await tester.tap(find.text('How Government Schemes Work'));
    await tester.pumpAndSettle();

    expect(find.text('Topic explanation'), findsOneWidget);
    expect(find.text('Practical example'), findsOneWidget);

    final detailScroll = find
        .byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down)
        .first;
    Future<void> scrollTo(Finder target) async {
      for (var i = 0; i < 15 && target.evaluate().isEmpty; i++) {
        await tester.drag(detailScroll, const Offset(0, -240));
        await tester.pumpAndSettle();
      }
      expect(target, findsOneWidget);
    }

    await scrollTo(find.text('Important points to remember'));
    await scrollTo(find.text('Quick reference material'));
    await scrollTo(find.text('Mark Topic as Completed'));

    await tester.tap(find.text('Mark Topic as Completed'));
    await tester.pumpAndSettle();
    expect(find.text('Topic Completed (Tap to Undo)'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('1 of 5 topics completed'), findsOneWidget);
  });

  testWidgets('Interactive Quiz supports Beginner/Intermediate/Advanced levels and topic selection', (tester) async {
    final topic = QuizDataService.topics.first;
    final beginnerQuestions = topic.questionsForDifficulty(QuizDifficulty.beginner);

    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.home));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Knowledge Quiz'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Beginner'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Intermediate'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Advanced'), findsOneWidget);

    // Select Beginner level and Government Schemes Basics topic
    final quizScroll = find.byType(Scrollable).last;
    await tester.drag(quizScroll, const Offset(0, -180));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilterChip, 'Beginner'));
    await tester.pumpAndSettle();

    await tester.drag(quizScroll, const Offset(0, -240));
    await tester.pumpAndSettle();
    await tester.tap(find.text(topic.title));
    await tester.pumpAndSettle();

    // Scroll back up to tap Start Quiz (2 Questions)
    await tester.drag(quizScroll, const Offset(0, 420));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Quiz (${beginnerQuestions.length} Questions)'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 2'), findsOneWidget);
    expect(find.text('BEGINNER'), findsOneWidget);
    expect(find.text('Score: 0 / 2'), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
    expect(find.text('B'), findsOneWidget);
    expect(find.text('C'), findsOneWidget);
    expect(find.text('D'), findsOneWidget);

    // Answer both Beginner questions correctly
    for (var i = 0; i < beginnerQuestions.length; i++) {
      final q = beginnerQuestions[i];
      final qScroll = find.byType(Scrollable).last;
      final optionFinder = find.text(q.options[q.correctIndex]);
      for (var step = 0; step < 5 && optionFinder.evaluate().isEmpty; step++) {
        await tester.drag(qScroll, const Offset(0, -180));
        await tester.pumpAndSettle();
      }
      await tester.tap(optionFinder);
      await tester.pumpAndSettle();

      final answerFinder = find.text('Correct answer!');
      for (var step = 0; step < 5 && answerFinder.evaluate().isEmpty; step++) {
        await tester.drag(qScroll, const Offset(0, -180));
        await tester.pumpAndSettle();
      }
      expect(answerFinder, findsOneWidget);
      expect(find.text(q.explanation), findsOneWidget);
      expect(find.text('Score: ${i + 1} / 2'), findsOneWidget);

      await tester.tap(
        find.text(i == beginnerQuestions.length - 1 ? 'See Results' : 'Next Question'),
      );
      await tester.pumpAndSettle();
    }

    expect(find.text('Quiz Results'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
    expect(find.text('100% Score'), findsOneWidget);
    expect(find.text('Total Questions'), findsOneWidget);
    expect(find.text('Correct'), findsOneWidget);
    expect(find.text('Incorrect'), findsOneWidget);
    expect(find.text('Retake Quiz'), findsOneWidget);
    expect(find.text('Back to Learning'), findsOneWidget);

    // Verify question-by-question explanations appear on the results page
    final resultsScroll = find.byType(Scrollable).last;
    await tester.drag(resultsScroll, const Offset(0, -320));
    await tester.pumpAndSettle();
    expect(find.text('Review & explanations'), findsOneWidget);
    expect(find.textContaining('Explanation:'), findsAtLeastNWidgets(1));

    // Tap Back to Learning and confirm navigation to Learning Hub
    await tester.drag(resultsScroll, const Offset(0, 320));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Back to Learning'));
    await tester.pumpAndSettle();
    expect(find.text('Learning Hub'), findsOneWidget);
  });

  testWidgets('Quick Reference displays concise scheme cards with summaries, eligibility, docs, steps, and links', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.reference));
    await tester.pumpAndSettle();

    expect(find.text('Quick Reference'), findsOneWidget);
    expect(find.text('At-a-Glance Scheme Reference'), findsOneWidget);
    expect(find.text('Scheme reference cards (14)'), findsOneWidget);

    final refScroll = find
        .byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down)
        .first;
    Future<void> scrollTo(Finder target) async {
      for (var i = 0; i < 15 && target.evaluate().isEmpty; i++) {
        await tester.drag(refScroll, const Offset(0, -240));
        await tester.pumpAndSettle();
      }
      expect(target, findsAtLeastNWidgets(1));
    }

    await scrollTo(find.text('Scheme summary'));
    await scrollTo(find.text('Eligibility conditions'));
    await scrollTo(find.text('Required documents'));
    await scrollTo(find.text('Application steps'));
    await scrollTo(find.text('Official website'));
  });

  testWidgets('Search screen finds schemes, services, eligibility, and procedures by keyword', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.search));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(FilterChip, 'Schemes'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Services'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Eligibility'), findsOneWidget);
    expect(find.widgetWithText(FilterChip, 'Procedures'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'income');
    await tester.pumpAndSettle();

    expect(find.textContaining('matching results for "income"'), findsOneWidget);
    expect(find.textContaining('Government Schemes ('), findsOneWidget);

    final searchScroll = find
        .byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.down)
        .first;
    final servicesHeader = find.textContaining('Services & Procedures (');
    for (var i = 0; i < 15 && servicesHeader.evaluate().isEmpty; i++) {
      await tester.drag(searchScroll, const Offset(0, -250));
      await tester.pumpAndSettle();
    }
    expect(servicesHeader, findsOneWidget);

    // Filter to Eligibility scope
    await tester.tap(find.widgetWithText(FilterChip, 'Eligibility'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Eligibility Rules ('), findsOneWidget);
    expect(find.textContaining('Services & Procedures ('), findsNothing);
  });

  testWidgets('Language switcher toggles BENIVO between English and Tamil', (tester) async {
    await tester.pumpWidget(const BenivoApp(initialRoute: AppRoutes.home));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to BENIVO!'), findsOneWidget);
    expect(find.text('Scheme categories'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    // Toggle to Tamil via the compact header pill
    await tester.tap(find.text('த'));
    await tester.pumpAndSettle();

    expect(find.text('BENIVO-க்கு வரவேற்கிறோம்!'), findsOneWidget);
    expect(find.text('திட்ட வகைகள்'), findsOneWidget);
    expect(find.text('முகப்பு'), findsOneWidget);
    expect(find.text('ஆராய்'), findsOneWidget);
    expect(find.text('வினாடி வினா'), findsOneWidget);
    expect(find.text('சுயவிவரம்'), findsOneWidget);
    expect(find.text('கல்வி'), findsOneWidget);

    // Switch back to English via Settings
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    expect(find.text('அமைப்புகள்'), findsOneWidget);
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
  });

  test('AppSettingsProvider changes language between English and Tamil', () async {
    final provider = AppSettingsProvider();
    expect(provider.language, AppLanguage.english);

    await provider.setLanguage(AppLanguage.tamil);
    expect(provider.language, AppLanguage.tamil);

    await provider.toggleLanguage();
    expect(provider.language, AppLanguage.english);
  });

  test('Validators normalize queries and validate HTTPS URLs', () {
    expect(Validators.normalizeQuery('  Health Card  '), 'health card');
    expect(Validators.isValidHttpsUrl('https://example.gov/scheme'), isTrue);
    expect(Validators.isValidHttpsUrl('http://example.gov/scheme'), isFalse);
    expect(Validators.isValidHttpsUrl('not-a-url'), isFalse);
  });
}
