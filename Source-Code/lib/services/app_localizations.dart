import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/app_settings_provider.dart';

enum AppLanguage {
  english('en', 'English', 'EN'),
  tamil('ta', 'தமிழ்', 'த');

  const AppLanguage(this.code, this.nativeName, this.shortCode);

  final String code;
  final String nativeName;
  final String shortCode;

  Locale get locale => Locale(code);

  bool get isTamil => this == AppLanguage.tamil;

  static AppLanguage fromCode(String? code) {
    return code == tamil.code ? AppLanguage.tamil : AppLanguage.english;
  }
}

/// Offline-first English & Tamil strings powering every BENIVO screen.
class AppStrings {
  const AppStrings(this.language);

  final AppLanguage language;

  bool get isTamil => language == AppLanguage.tamil;

  String t(String en, String ta) => isTamil ? ta : en;

  // Brand & common
  String get appTagline => t(
        'Government services made simple',
        'அரசு சேவைகள் இனி எளிமை',
      );
  String get loadingGuide => t(
        'Loading your guide...',
        'உங்கள் வழிகாட்டி ஏற்றப்படுகிறது...',
      );
  String get reset => t('Reset', 'மீட்டமை');
  String get clear => t('Clear', 'அழி');
  String get seeAll => t('See all', 'அனைத்தும் காண்க');
  String get search => t('Search', 'தேடு');
  String get savedItems => t('Saved items', 'சேமித்தவை');
  String get settings => t('Settings', 'அமைப்புகள்');
  String get all => t('All', 'அனைத்தும்');
  String get next => t('Next', 'அடுத்து');
  String get skip => t('Skip', 'தவிர்');
  String get continueText => t('Continue', 'தொடரவும்');
  String get done => t('Done', 'முடிந்தது');
  String get saveScheme => t('Save scheme', 'திட்டத்தைச் சேமி');
  String get removeBookmark => t('Remove bookmark', 'புக்மார்க்கை நீக்கு');
  String get fullGuide => t('Full guide', 'முழு வழிகாட்டி');
  String get viewDetails => t('View details', 'விவரங்களைப் பார்க்க');
  String get copyLink => t('Copy link', 'இணைப்பை நகலெடு');

  // Navigation tabs
  String get navHome => t('Home', 'முகப்பு');
  String get navExplore => t('Explore', 'ஆராய்');
  String get navQuiz => t('Quiz', 'வினாடி வினா');
  String get navProfile => t('Profile', 'சுயவிவரம்');

  // Welcome screen
  String get welcomeToBenivo => t('Welcome to BENIVO', 'BENIVO-க்கு வரவேற்கிறோம்');
  String get welcomeDescription => t(
        'BENIVO helps you understand government schemes, procedures, and services in simple language — so you know what to do and which documents to keep ready.',
        'அரசு திட்டங்கள், நடைமுறைகள் மற்றும் சேவைகளை எளிய மொழியில் புரிந்து கொள்ள BENIVO உதவுகிறது — என்ன செய்ய வேண்டும், எந்த ஆவணங்களைத் தயாராக வைக்க வேண்டும் என்பதை எளிதாக அறிந்து கொள்ளலாம்.',
      );
  String get welcomeHighlightSchemesTitle => t('Government schemes', 'அரசு திட்டங்கள்');
  String get welcomeHighlightSchemesSub => t(
        'Benefits and eligibility explained clearly in plain words.',
        'பயன்கள் மற்றும் தகுதிகள் எளிய சொற்களில் தெளிவாக விளக்கப்பட்டுள்ளன.',
      );
  String get welcomeHighlightProceduresTitle => t('Simple procedures', 'எளிய நடைமுறைகள்');
  String get welcomeHighlightProceduresSub => t(
        'Follow step-by-step instructions and document checklists.',
        'படிப்படியான வழிகாட்டிகள் மற்றும் ஆவணச் சரிபார்ப்புப் பட்டியல்களைப் பின்பற்றவும்.',
      );
  String get welcomeHighlightServicesTitle => t('Public services', 'பொது சேவைகள்');
  String get welcomeHighlightServicesSub => t(
        'Find timelines, fees, and offline guides anytime.',
        'கால அளவுகள், கட்டணங்கள் மற்றும் ஆஃப்லைன் வழிகாட்டிகளை எப்போது வேண்டுமானாலும் காண்க.',
      );
  String get getStarted => t('Get Started', 'தொடங்குங்கள்');
  String get exploreAsGuest => t('Explore as Guest', 'விருந்தினராக ஆராயுங்கள்');
  String get noAccountNote => t(
        'No account required • Easy for all age groups',
        'கணக்கு தேவையில்லை • அனைத்து வயதினருக்கும் எளிது',
      );

  // Onboarding
  String get onboardingHeader => t('BENIVO Guide', 'BENIVO வழிகாட்டி');
  String get onboard1Badge => t('STEP 1 OF 3 • SCHEMES', 'படி 1 / 3 • திட்டங்கள்');
  String get onboard1Title => t('Understand Schemes Clearly', 'திட்டங்களைத் தெளிவாகப் புரிந்து கொள்ளுங்கள்');
  String get onboard1Desc => t(
        'Browse government schemes with simple summaries of benefits, eligibility, and required documents—written in clear language for all ages.',
        'பயன்கள், தகுதி மற்றும் தேவையான ஆவணங்களின் எளிய சுருக்கங்களுடன் அரசு திட்டங்களை அனைவரும் எளிதில் புரிந்துகொள்ளும் வகையில் காண்க.',
      );
  String get onboard2Badge => t('STEP 2 OF 3 • PROCEDURES', 'படி 2 / 3 • நடைமுறைகள்');
  String get onboard2Title => t('Procedures & Real Examples', 'நடைமுறைகள் & எடுத்துக்காட்டுகள்');
  String get onboard2Desc => t(
        'Follow step-by-step government procedures and learn through practical examples so you always know what to prepare and do next.',
        'படிப்படியான அரசு நடைமுறைகளைப் பின்பற்றி, நடைமுறை எடுத்துக்காட்டுகள் மூலம் அடுத்து என்ன செய்ய வேண்டும் என்பதை அறிந்து கொள்ளுங்கள்.',
      );
  String get onboard3Badge => t('STEP 3 OF 3 • QUIZZES', 'படி 3 / 3 • வினாடி வினா');
  String get onboard3Title => t('Test Knowledge with Quizzes', 'வினாடி வினா மூலம் அறிவைச் சோதியுங்கள்');
  String get onboard3Desc => t(
        'Reinforce what you learned through short, friendly quizzes and keep handy quick-reference answers ready even offline.',
        'எளிய வினாடி வினாக்கள் மூலம் கற்றதை உறுதிப்படுத்திக் கொண்டு, ஆஃப்லைனிலும் விரைவுக் குறிப்புகளைப் பயன்படுத்துங்கள்.',
      );

  // Home dashboard
  String get welcomeBackBadge => t('WELCOME BACK', 'மீண்டும் வருக');
  String get exploringAsGuestBadge => t('EXPLORING AS GUEST', 'விருந்தினர் பயன்முறை');
  String get welcomeToBenivoBang => t('Welcome to BENIVO!', 'BENIVO-க்கு வரவேற்கிறோம்!');
  String get welcomeGuestBang => t('Welcome, Guest!', 'வணக்கம், விருந்தினரே!');
  String get homeBannerSubtitle => t(
        'Find clear guides for government schemes, documents, and step-by-step services.',
        'அரசு திட்டங்கள், ஆவணங்கள் மற்றும் படிப்படியான சேவைகளுக்கான தெளிவான வழிகாட்டிகளைக் காண்க.',
      );
  String get homeSearchHint => t(
        'Search schemes, topics, or procedures...',
        'திட்டங்கள், தலைப்புகள் அல்லது நடைமுறைகளைத் தேடு...',
      );
  String get schemeCategories => t('Scheme categories', 'திட்ட வகைகள்');
  String get popularTopics => t('Popular topics', 'பிரபலமான தலைப்புகள்');
  String get popularTopicsSub => t(
        'Quick access to commonly searched guides.',
        'அதிகம் தேடப்படும் வழிகாட்டிகளுக்கு விரைவான அணுகல்.',
      );
  String get recentlyViewed => t('Recently viewed', 'சமீபத்தில் பார்த்தவை');
  String get nothingViewedYet => t('Nothing viewed yet', 'இன்னும் எதுவும் பார்க்கவில்லை');
  String get nothingViewedDesc => t(
        'Schemes and procedures you open will appear here for quick return.',
        'நீங்கள் திறக்கும் திட்டங்களும் நடைமுறைகளும் விரைவாக மீண்டும் காண இங்கே தோன்றும்.',
      );
  String get learningHubTitle => t('Learning hub', 'கற்றல் மையம்');
  String get learningHubSub => t(
        'Topic lessons, examples & easy reference notes',
        'தலைப்புப் பாடங்கள், எடுத்துக்காட்டுகள் & குறிப்புகள்',
      );
  String get stepGuidanceTitle => t('Step-by-step guidance', 'படிப்படியான வழிகாட்டி');
  String get stepGuidanceSub => t(
        'Track all 5 stages from scheme to submission',
        'திட்டம் முதல் சமர்ப்பிப்பு வரை 5 நிலைகளையும் பின்தொடரவும்',
      );
  String get practicalExamplesTitle => t('Practical real-life examples', 'நடைமுறை எடுத்துக்காட்டுகள்');
  String get practicalExamplesSub => t(
        'Fictional case studies for eligibility, docs & steps',
        'தகுதி, ஆவணங்கள் & படிகளுக்கான கற்பனை எடுத்துக்காட்டுகள்',
      );
  String get quickReference => t('Quick reference', 'விரைவுக் குறிப்பு');
  String get quickReferenceSub => t(
        'Handy shortcuts whenever you need help.',
        'உதவி தேவைப்படும்போது விரைவான குறுக்குவழிகள்.',
      );
  String get savedGuides => t('Saved guides', 'சேமித்த வழிகாட்டிகள்');
  String get faqsAnswers => t('FAQs & answers', 'கேள்விகள் & பதில்கள்');
  String get byTopic => t('By topic', 'தலைப்பு வாரியாக');
  String get eligibilityGuide => t('Eligibility guide', 'தகுதி வழிகாட்டி');
  String get whoMayQualify => t('Who may qualify', 'யார் தகுதி பெறலாம்');
  String get quickQuiz => t('Quick quiz', 'விரைவு வினாடி வினா');
  String get testKnowledge => t('Test knowledge', 'அறிவைச் சோதிக்கவும்');

  // Screen titles
  String get titleExplore => t('Explore', 'ஆராய்');
  String get titleSchemes => t('Schemes', 'திட்டங்கள்');
  String get titleServices => t('Services', 'சேவைகள்');
  String get titleCategories => t('Scheme Categories', 'திட்ட வகைகள்');
  String get titleSchemeDetails => t('Scheme Details', 'திட்ட விவரங்கள்');
  String get titleEligibilityGuide => t('Eligibility Guide', 'தகுதி வழிகாட்டி');
  String get titleStepGuide => t('Step-by-Step Guide', 'படிப்படியான வழிகாட்டி');
  String get titleDocumentsGuide => t('Documents Guide', 'ஆவணங்கள் வழிகாட்டி');
  String get titleApplyGuide => t('Application Guidance', 'விண்ணப்ப வழிகாட்டி');
  String get titlePracticalExamples => t('Practical Examples', 'நடைமுறை எடுத்துக்காட்டுகள்');
  String get titleFaq => t('Frequently Asked Questions', 'அடிக்கடி கேட்கப்படும் கேள்விகள்');
  String get titleLearningHub => t('Learning Hub', 'கற்றல் மையம்');
  String get titleKnowledgeQuiz => t('Knowledge Quiz', 'அறிவு வினாடி வினா');
  String get titleQuizResults => t('Quiz Results', 'வினாடி வினா முடிவுகள்');
  String get titleQuickReference => t('Quick Reference', 'விரைவுக் குறிப்பு');
  String get titleSavedItems => t('Saved Items', 'சேமித்தவை');
  String get titleProfile => t('Profile', 'சுயவிவரம்');
  String get titleSettings => t('Settings', 'அமைப்புகள்');

  // Scheme detail section headings
  String get secOverview => t('Scheme overview', 'திட்டக் கண்ணோட்டம்');
  String get secPurpose => t('Purpose', 'நோக்கம்');
  String get secBenefits => t('Benefits', 'பயன்கள்');
  String get secEligibility => t('Eligibility', 'தகுதி');
  String get secDocuments => t('Required documents', 'தேவையான ஆவணங்கள்');
  String get secApplicationProcess => t('Application process', 'விண்ணப்ப செயல்முறை');
  String get secOfficialLinks => t('Official reference links', 'அதிகாரப்பூர்வ இணைய இணைப்புகள்');

  // Search
  String get searchHint => t(
        'Search schemes, eligibility, services...',
        'திட்டங்கள், தகுதி, சேவைகளைத் தேடு...',
      );
  String get scopeAll => t('All', 'அனைத்தும்');
  String get scopeSchemes => t('Schemes', 'திட்டங்கள்');
  String get scopeServices => t('Services', 'சேவைகள்');
  String get scopeEligibility => t('Eligibility', 'தகுதி');
  String get scopeProcedures => t('Procedures', 'நடைமுறைகள்');
  String get popularKeywords => t('Popular keywords', 'பிரபலமான சொற்கள்');

  // Quiz
  String get quizLevelsHeader => t('QUIZ LEVELS & TOPICS', 'வினாடி வினா நிலைகள் & தலைப்புகள்');
  String get quizLevelsTitle => t(
        'Pick a difficulty level and topic, then start your quiz.',
        'கடின நிலையையும் தலைப்பையும் தேர்ந்தெடுத்து வினாடி வினாவைத் தொடங்கவும்.',
      );
  String get quizStep1 => t('1. Select difficulty level', '1. கடின நிலையைத் தேர்ந்தெடுக்கவும்');
  String get quizStep2 => t('2. Select a topic', '2. தலைப்பைத் தேர்ந்தெடுக்கவும்');
  String get quizAllLevels => t('All Levels', 'அனைத்து நிலைகள்');
  String get quizAllTopics => t('All Topics', 'அனைத்து தலைப்புகள்');
  String get quizBeginner => t('Beginner', 'தொடக்கநிலை');
  String get quizIntermediate => t('Intermediate', 'இடைநிலை');
  String get quizAdvanced => t('Advanced', 'மேம்பட்ட நிலை');
  String get quizStudyFirst => t('Study in Learning Hub first', 'முதலில் கற்றல் மையத்தில் படிக்கவும்');
  String get quizStudyFirstSub => t(
        'Read topic explanations, examples & key points',
        'தலைப்பு விளக்கங்கள், எடுத்துக்காட்டுகள் & முக்கியக் குறிப்புகளைப் படிக்கவும்',
      );
  String get retakeQuiz => t('Retake Quiz', 'மீண்டும் முயற்சி செய்');
  String get backToLearning => t('Back to Learning', 'கற்றலுக்குத் திரும்பு');
  String get totalQuestions => t('Total Questions', 'மொத்த கேள்விகள்');
  String get correctLabel => t('Correct', 'சரி');
  String get incorrectLabel => t('Incorrect', 'தவறு');

  // Profile & Settings
  String get guestExplorer => t('Guest Explorer', 'விருந்தினர் பயனர்');
  String get benivoLearner => t('BENIVO Learner', 'BENIVO கற்பவர்');
  String get guestSubtitle => t(
        'Exploring freely without an account',
        'கணக்கின்றி சுதந்திரமாக ஆராய்கிறீர்கள்',
      );
  String get learnerSubtitle => t(
        'Offline progress saved on this device',
        'முன்னேற்றம் இந்தச் சாதனத்தில் ஆஃப்லைனில் சேமிக்கப்பட்டுள்ளது',
      );
  String get yourLibraryPrefs => t('Your library & preferences', 'உங்கள் நூலகம் & விருப்பங்கள்');
  String get displayAndReadability => t('Display & readability', 'காட்சி & வாசிப்புத் திறன்');
  String get appLanguageTitle => t('App language', 'பயன்பாட்டு மொழி');
  String get appLanguageDesc => t(
        'Switch between English and Tamil across BENIVO.',
        'BENIVO முழுவதும் ஆங்கிலம் மற்றும் தமிழ் இடையே மாற்றவும்.',
      );
  String get appThemeTitle => t('App theme', 'பயன்பாட்டு தீம்');
  String get appThemeDesc => t(
        'Blue & white Light theme is recommended for bright readability.',
        'தெளிவான வாசிப்புக்கு நீலம் மற்றும் வெள்ளை ஒளி தீம் பரிந்துரைக்கப்படுகிறது.',
      );
  String get lightTheme => t('Light', 'ஒளி');
  String get darkTheme => t('Dark', 'இருள்');
  String get systemTheme => t('System', 'சாதனம்');
  String get readingTextSize => t('Reading text size', 'வாசிப்பு எழுத்து அளவு');
  String get readingTextSizeDesc => t(
        'Make text larger for more comfortable reading across all screens.',
        'அனைத்து திரைகளிலும் எளிதாகப் படிக்க எழுத்துகளைப் பெரிதாக்குங்கள்.',
      );
  String get textSizePreview => t(
        'Preview: Follow these steps to prepare your documents clearly.',
        'முன்னோட்டம்: உங்கள் ஆவணங்களைத் தெளிவாகத் தயாரிக்க இந்தப் படிகளைப் பின்பற்றவும்.',
      );
  String get aboutTitle => t('About', 'பயன்பாடு பற்றி');
  String get versionLabel => t('Version', 'பதிப்பு');
  String get appIdLabel => t('Application ID', 'பயன்பாட்டு ஐடி');
  String get replayWalkthrough => t('View app walkthrough', 'பயன்பாட்டு அறிமுகத்தைக் காண்க');
  String get replayWalkthroughSub => t(
        'Replay the 3-step BENIVO introduction',
        '3-படி BENIVO அறிமுகத்தை மீண்டும் பார்க்கவும்',
      );

  // Category localization
  String categoryName(String id, String fallback) {
    if (!isTamil) return fallback;
    return switch (id) {
      'all' => 'அனைத்தும்',
      'education' => 'கல்வி',
      'agriculture' => 'வேளாண்மை',
      'health_care' => 'சுகாதாரம்',
      'employment' => 'வேலைவாய்ப்பு',
      'women_empowerment' => 'மகளிர் மேம்பாடு',
      'housing' => 'வீட்டுவசதி',
      'financial_assistance' => 'நிதி உதவி',
      _ => fallback,
    };
  }

  String categoryDescription(String id, String fallback) {
    if (!isTamil) return fallback;
    return switch (id) {
      'all' => 'அனைத்து அரசு திட்டங்களையும் சேவைகளையும் காண்க',
      'education' => 'உதவித்தொகைகள், கட்டணச் சலுகைகள், புத்தகங்கள் மற்றும் மாணவர் கற்றல் மானியங்கள்.',
      'agriculture' => 'விவசாயி வருமான உதவி, பயிர் காப்பீடு, விதைகள் மற்றும் உபகரண உதவி.',
      'health_care' => 'பணமில்லா மருத்துவமனை சிகிச்சை, மருந்துகள் மற்றும் குடும்ப நல ஆதரவு.',
      'employment' => 'திறன் பயிற்சி, வேலைவாய்ப்புத் திட்டங்கள் மற்றும் வாழ்வாதார வாய்ப்புகள்.',
      'women_empowerment' => 'பெண்கள் பாதுகாப்பு, தாய்மை நலம், சேமிப்பு மற்றும் சிறு தொழில் ஆதரவு.',
      'housing' => 'குறைந்த விலை வீடுகள், கட்டுமான மானியங்கள் மற்றும் மின் இணைப்பு உதவிகள்.',
      'financial_assistance' => 'ஓய்வூதியம், நேரடி பணப் பரிமாற்றம், சிறு கடன்கள் மற்றும் நல உதவிகள்.',
      _ => fallback,
    };
  }

  String textScaleLabel(AppTextScale scale) {
    return switch (scale) {
      AppTextScale.standard => t('Normal', 'இயல்பு'),
      AppTextScale.comfortable => t('Medium', 'நடுத்தரம்'),
      AppTextScale.large => t('Large', 'பெரியது'),
    };
  }

  String difficultyLabel(String englishLabel) {
    return switch (englishLabel) {
      'Beginner' => quizBeginner,
      'Intermediate' => quizIntermediate,
      'Advanced' => quizAdvanced,
      _ => englishLabel,
    };
  }
}

extension LocalizationContext on BuildContext {
  AppStrings get l10n => AppStrings(watch<AppSettingsProvider>().language);
  AppStrings get l10nRead => AppStrings(read<AppSettingsProvider>().language);
}
