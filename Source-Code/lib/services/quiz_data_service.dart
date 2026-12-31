import 'package:material_ui/material_ui.dart';

import '../models/quiz_models.dart';

/// Multiple-choice quiz bank (4 options per question) organized by
/// government service topics and Beginner / Intermediate / Advanced levels.
abstract final class QuizDataService {
  static const List<QuizTopic> topics = [
    QuizTopic(
      id: 'quiz-schemes-basics',
      title: 'Government Schemes Basics',
      subtitle: 'Benefits, DBT transfers, and choosing the right scheme',
      icon: Icons.account_balance_rounded,
      questions: [
        // Beginner
        QuizQuestion(
          id: 'q-sb-1',
          difficulty: QuizDifficulty.beginner,
          question: 'What is the best first step before applying for any government scheme?',
          options: [
            'Check eligibility rules and required documents',
            'Pay an agent before reading the rules',
            'Submit two duplicate forms immediately',
            'Skip the official portal notice',
          ],
          correctIndex: 0,
          explanation:
              'Checking eligibility and preparing required documents first prevents wasted time and application rejections.',
        ),
        QuizQuestion(
          id: 'q-sb-2',
          difficulty: QuizDifficulty.beginner,
          question: 'How does a family health coverage card usually help at an approved hospital?',
          options: [
            'It gives a loan that must be repaid with interest',
            'It covers eligible treatment without large upfront cash bills',
            'It only works for buying gym equipment',
            'It replaces your birth certificate',
          ],
          correctIndex: 1,
          explanation:
              'Health coverage cards provide cashless treatment for covered procedures at empaneled hospitals.',
        ),
        // Intermediate
        QuizQuestion(
          id: 'q-sb-3',
          difficulty: QuizDifficulty.intermediate,
          question: 'What does DBT (Direct Benefit Transfer) mean in government schemes?',
          options: [
            'Collecting cash only from a municipal counter',
            'Sending approved funds directly to your linked bank account',
            'Receiving a discount coupon by post',
            'Paying an extra service charge to a broker',
          ],
          correctIndex: 1,
          explanation:
              'DBT transfers scholarships, pensions, and subsidies straight into the applicant’s bank account without middlemen.',
        ),
        QuizQuestion(
          id: 'q-sb-4',
          difficulty: QuizDifficulty.intermediate,
          question: 'Which type of government financial support normally requires scheduled repayment?',
          options: [
            'Student merit scholarship',
            'Senior citizen welfare pension',
            'Working-capital micro-loan',
            'Maternal nutrition grant',
          ],
          correctIndex: 2,
          explanation:
              'Grants, scholarships, and pensions do not need repayment; micro-loans are borrowed capital with a repayment plan.',
        ),
        // Advanced
        QuizQuestion(
          id: 'q-sb-5',
          difficulty: QuizDifficulty.advanced,
          question: 'Why might a homeowner who already owns a permanent house be rejected for a first-time housing grant?',
          options: [
            'Because housing grants exclude families who already own a permanent dwelling',
            'Because homeowners are not allowed to use bank accounts',
            'Because electricity bills are too high',
            'Because applications can only be filed by students',
          ],
          correctIndex: 0,
          explanation:
              'First-time housing subsidies target households without an existing permanent home; existing homeowners can check utility or solar upgrades instead.',
        ),
        QuizQuestion(
          id: 'q-sb-6',
          difficulty: QuizDifficulty.advanced,
          question: 'When can an applicant usually enroll in two different government schemes at once?',
          options: [
            'Never—only one scheme is allowed per lifetime',
            'When the schemes cover distinct needs without duplicating the exact same benefit',
            'Only if they use two different names',
            'Only by paying a private fee',
          ],
          correctIndex: 1,
          explanation:
              'Citizens can often receive support for separate needs (such as health coverage and education), unless a scheme explicitly bars overlapping benefits.',
        ),
      ],
    ),
    QuizTopic(
      id: 'quiz-eligibility-docs',
      title: 'Eligibility & Document Readiness',
      subtitle: 'Criteria, name matching, and preparing clean copies',
      icon: Icons.folder_copy_outlined,
      questions: [
        // Beginner
        QuizQuestion(
          id: 'q-ed-1',
          difficulty: QuizDifficulty.beginner,
          question: 'Which five factors do most schemes check for eligibility?',
          options: [
            'Favorite color, height, hobbies, phone brand, and shoe size',
            'Age, household income, occupation, location, and special conditions',
            'Only your social media followers',
            'Only whether you own a car',
          ],
          correctIndex: 1,
          explanation:
              'Most schemes evaluate age, household income, occupation, residence location, and scheme-specific rules.',
        ),
        QuizQuestion(
          id: 'q-ed-2',
          difficulty: QuizDifficulty.beginner,
          question: 'What should you carry when visiting an office for in-person document verification?',
          options: [
            'Only a hand-written note with your name',
            'Original documents along with one clear set of photocopies',
            'Only an old expired utility bill',
            'Nothing—staff will guess your details',
          ],
          correctIndex: 1,
          explanation:
              'Officers inspect your original papers on the spot, keep the photocopies for the file, and return your originals.',
        ),
        // Intermediate
        QuizQuestion(
          id: 'q-ed-3',
          difficulty: QuizDifficulty.intermediate,
          question: 'Why should your name and date of birth match across all uploaded documents?',
          options: [
            'To make the PDF file smaller',
            'To prevent verification delays or rejection',
            'So the portal changes its theme color',
            'It only matters for sports clubs',
          ],
          correctIndex: 1,
          explanation:
              'Spelling differences or initials between ID proof, bank records, and certificates are a top cause of delays.',
        ),
        QuizQuestion(
          id: 'q-ed-4',
          difficulty: QuizDifficulty.intermediate,
          question: 'Where do you usually obtain an official current-year Income Certificate?',
          options: [
            'Local revenue office or authorized citizen service portal',
            'A neighborhood grocery store',
            'Any private travel agency',
            'A social media group chat',
          ],
          correctIndex: 0,
          explanation:
              'Income certificates are issued by the local revenue office, municipal portal, or authorized service center.',
        ),
        // Advanced
        QuizQuestion(
          id: 'q-ed-5',
          difficulty: QuizDifficulty.advanced,
          question: 'If a student’s mark sheet says "Anita K." and her bank passbook says "Anita Kumari", what is the safest step?',
          options: [
            'Submit anyway and hope the system ignores it',
            'Align the name on the bank record or ID before applying for DBT',
            'Leave the bank account field blank',
            'Erase the initial with correction fluid',
          ],
          correctIndex: 1,
          explanation:
              'Fixing name mismatches before submission prevents direct benefit bank transfers from bouncing during automated checks.',
        ),
        QuizQuestion(
          id: 'q-ed-6',
          difficulty: QuizDifficulty.advanced,
          question: 'What is the purpose of an "Exclusion Rule" in scheme eligibility?',
          options: [
            'It lists conditions that disqualify an applicant even if they meet age or income limits',
            'It speeds up the internet browser',
            'It automatically approves every application',
            'It waives all document requirements',
          ],
          correctIndex: 0,
          explanation:
              'Exclusion rules specify disqualifying criteria—such as already receiving another regular government pension.',
        ),
      ],
    ),
    QuizTopic(
      id: 'quiz-procedures-safety',
      title: 'Procedures & Portal Safety',
      subtitle: 'Official websites, receipts, tracking, and OTP safety',
      icon: Icons.verified_user_outlined,
      questions: [
        // Beginner
        QuizQuestion(
          id: 'q-ps-1',
          difficulty: QuizDifficulty.beginner,
          question: 'What should you always save right after submitting an application?',
          options: [
            'Only the browser history',
            'Your application or acknowledgment number',
            'Nothing is needed after pressing Submit',
            'Someone else’s phone number',
          ],
          correctIndex: 1,
          explanation:
              'Your acknowledgment number lets you track verification progress and download your approved certificate.',
        ),
        QuizQuestion(
          id: 'q-ps-2',
          difficulty: QuizDifficulty.beginner,
          question: 'Is it ever safe to share your OTP or banking PIN during a government application?',
          options: [
            'Yes, if someone calls claiming to speed up approval',
            'Yes, in public comment sections',
            'No—never share OTPs, PINs, or passwords with anyone',
            'Only on weekends',
          ],
          correctIndex: 2,
          explanation:
              'Official staff never ask for your banking PIN, password, or personal OTP over phone or message.',
        ),
        // Intermediate
        QuizQuestion(
          id: 'q-ps-3',
          difficulty: QuizDifficulty.intermediate,
          question: 'How can you recognize an official Indian government portal address?',
          options: [
            'It ends with .gov or .gov.in and uses https://',
            'It arrives as a shortened link from an unknown number',
            'It asks for your ATM PIN on the homepage',
            'It promises instant cash without checking ID',
          ],
          correctIndex: 0,
          explanation:
              'Official portals use https:// and verified government domains like .gov or .gov.in.',
        ),
        QuizQuestion(
          id: 'q-ps-4',
          difficulty: QuizDifficulty.intermediate,
          question: 'Can citizens apply offline if they are not comfortable using an online portal?',
          options: [
            'No, online is the only option for every service',
            'Yes—many services accept in-person forms at authorized offices or helpdesks',
            'Only if they mail cash in an envelope',
            'Only through unofficial social media pages',
          ],
          correctIndex: 1,
          explanation:
              'Many schemes and services support in-person applications at municipal desks or citizen service centers.',
        ),
        // Advanced
        QuizQuestion(
          id: 'q-ps-5',
          difficulty: QuizDifficulty.advanced,
          question: 'What should you do if a status check shows "Query / Correction Raised"?',
          options: [
            'Create five brand-new applications',
            'Upload or submit the requested clearer document promptly',
            'Ignore it forever',
            'Share your bank PIN with a stranger',
          ],
          correctIndex: 1,
          explanation:
              'Responding quickly to a verification query with the requested clearer copy keeps your existing application moving.',
        ),
        QuizQuestion(
          id: 'q-ps-6',
          difficulty: QuizDifficulty.advanced,
          question: 'When paying a fee at an offline citizen service counter, what must you always collect?',
          options: [
            'An official stamped payment receipt showing the statutory fee and reference ID',
            'A verbal promise with no paper',
            'Someone else’s application slip',
            'Nothing at all',
          ],
          correctIndex: 0,
          explanation:
              'Always pay only the posted statutory fee and collect a stamped official receipt with your reference number.',
        ),
      ],
    ),
  ];

  static QuizTopic buildSessionTopic({
    QuizTopic? selectedTopic,
    QuizDifficulty? difficulty,
  }) {
    final sourceTopics = selectedTopic == null ? topics : [selectedTopic];
    final filteredQuestions = <QuizQuestion>[
      for (final topic in sourceTopics) ...topic.questionsForDifficulty(difficulty),
    ];

    final levelLabel = difficulty == null ? 'All Levels' : difficulty.label;
    final topicTitle = selectedTopic?.title ?? 'All Topics';

    return QuizTopic(
      id: '${selectedTopic?.id ?? 'all'}-${difficulty?.name ?? 'all'}',
      title: '$topicTitle ($levelLabel)',
      subtitle: '${filteredQuestions.length} questions',
      icon: selectedTopic?.icon ?? Icons.emoji_events_rounded,
      questions: filteredQuestions,
    );
  }
}
