import 'package:material_ui/material_ui.dart';

import '../models/learning_module.dart';

/// Topic-specific learning modules explaining government services in plain,
/// accessible language with examples, important points, and quick references.
abstract final class LearningDataService {
  static const String trackerKey = 'learning-topics';

  static const List<LearningTopic> topics = [
    LearningTopic(
      id: 'learn-schemes-basics',
      title: 'How Government Schemes Work',
      subtitle: 'Understand benefits, departments, and timelines',
      badge: 'BASICS',
      readTime: '3 min read',
      icon: Icons.account_balance_rounded,
      explanation:
          'A government scheme is a public support program created to help citizens with specific needs—such as education, farming, health care, housing, or pensions. Each scheme is managed by a designated department and follows published rules on who can apply, what documents are needed, and how benefits are delivered.',
      exampleTitle: 'Sample Example: Direct Tuition vs. Cashless Card',
      exampleBody:
          'If a student applies for a scholarship (fictional example), the approved tuition money goes straight into their bank account. If a family enrolls in a health coverage card, they do not receive cash—instead, the approved hospital bills are covered directly when they show the card.',
      importantPoints: [
        'Every scheme has a specific purpose and target group.',
        'Most financial benefits are sent directly to your bank account (DBT).',
        'Reading the scheme summary first helps you avoid applying for the wrong program.',
        'Always check whether an application is open year-round or has a deadline.',
      ],
      referenceMaterials: [
        LearningReferenceItem(
          term: 'DBT (Direct Benefit Transfer)',
          summary: 'Government transfers money straight into the applicant’s linked bank account without middlemen.',
        ),
        LearningReferenceItem(
          term: 'Acknowledgment / Reference ID',
          summary: 'A unique tracking number given right after you submit an application.',
        ),
        LearningReferenceItem(
          term: 'Empaneled Hospital / Center',
          summary: 'An approved clinic, bank, or office authorized to deliver a scheme’s service.',
        ),
      ],
    ),
    LearningTopic(
      id: 'learn-eligibility',
      title: 'Understanding Eligibility Rules',
      subtitle: 'Age, income, occupation, and location checks',
      badge: 'ELIGIBILITY',
      readTime: '3 min read',
      icon: Icons.checklist_rounded,
      explanation:
          'Eligibility rules decide who qualifies for a scheme so public funds reach the intended people. Most schemes look at five simple factors: your age, household income, occupation (like student, farmer, or senior), where you live, and any special conditions such as not already owning a permanent home.',
      exampleTitle: 'Sample Example: Checking All Five Rules Together',
      exampleBody:
          'A fictional retiree aged 66 meets the age rule (60+) and residence rule for a senior pension, but still needs to check the annual income limit and confirm they do not already receive another government pension.',
      importantPoints: [
        'You must meet ALL required conditions—not just one or two.',
        'Income limits are usually measured per household for the full year.',
        'Some schemes are national, while others apply only to a specific state or city.',
        'If one scheme does not fit, check another in the same category.',
      ],
      referenceMaterials: [
        LearningReferenceItem(
          term: 'Household Income Limit',
          summary: 'Maximum combined yearly earnings allowed for a family to qualify.',
        ),
        LearningReferenceItem(
          term: 'Domicile / Residence Proof',
          summary: 'A document showing you permanently live in the eligible state or district.',
        ),
        LearningReferenceItem(
          term: 'Exclusion Rule',
          summary: 'A condition that disqualifies an applicant (for example, already receiving a duplicate benefit).',
        ),
      ],
    ),
    LearningTopic(
      id: 'learn-documents',
      title: 'Preparing & Matching Documents',
      subtitle: 'Prevent delays with clean, consistent papers',
      badge: 'DOCUMENTS',
      readTime: '4 min read',
      icon: Icons.folder_copy_outlined,
      explanation:
          'Documents prove that the details on your application are true. Even when someone qualifies, applications are often delayed because of blurry scans, expired certificates, or small spelling differences between an ID card and a bank passbook.',
      exampleTitle: 'Sample Example: Fixing a Name Mismatch Early',
      exampleBody:
          'Before applying for a scholarship (fictional case), a student noticed her school mark sheet showed "Anita K." while her bank passbook showed "Anita Kumari". Updating the passbook first prevented her direct transfer from being rejected.',
      importantPoints: [
        'Check that your full name, date of birth, and address match across every paper.',
        'Scan or photograph documents flat in bright light with all four corners visible.',
        'Use a current-year income or residence certificate when required.',
        'Keep both digital copies (PDF/JPG) and a physical folder with originals.',
      ],
      referenceMaterials: [
        LearningReferenceItem(
          term: 'Photo ID Proof',
          summary: 'Official card showing your photo, full name, and date of birth.',
        ),
        LearningReferenceItem(
          term: 'IFSC / Bank Passbook Page',
          summary: 'Shows your account number and branch code needed for direct payments.',
        ),
        LearningReferenceItem(
          term: 'Self-Declaration',
          summary: 'A signed statement confirming basic facts (such as annual income) when allowed.',
        ),
      ],
    ),
    LearningTopic(
      id: 'learn-applying',
      title: 'Applying Online vs. In-Person',
      subtitle: 'Official portals, offices, fees, and safety',
      badge: 'PROCEDURES',
      readTime: '4 min read',
      icon: Icons.language_rounded,
      explanation:
          'Many government services let you choose between applying online from a phone or computer, or visiting an authorized local office. Both routes follow the same rules—the difference is whether you upload files yourself or hand copies to a staff member at a counter.',
      exampleTitle: 'Sample Example: Choosing the Right Mode',
      exampleBody:
          'A young job seeker comfortable with a smartphone applies online in 15 minutes and downloads a digital receipt. An older adult who prefers personal help visits a citizen service center with originals and receives a stamped paper slip.',
      importantPoints: [
        'Use only official government websites (typically ending in .gov or .gov.in).',
        'Review every typed field before pressing Submit.',
        'Pay only the posted statutory fee and always keep the official receipt.',
        'Never share OTPs, banking PINs, or passwords with anyone.',
      ],
      referenceMaterials: [
        LearningReferenceItem(
          term: '.gov / .gov.in Domain',
          summary: 'Standard web ending used by verified official government portals.',
        ),
        LearningReferenceItem(
          term: 'Statutory Fee',
          summary: 'The official published government fee—avoid paying unofficial extra charges.',
        ),
        LearningReferenceItem(
          term: 'OTP (One-Time Password)',
          summary: 'A temporary code sent to your phone to confirm it is really you—never share it.',
        ),
      ],
    ),
    LearningTopic(
      id: 'learn-tracking',
      title: 'Tracking Status & Follow-Up',
      subtitle: 'Using receipt numbers and resolving queries',
      badge: 'FOLLOW-UP',
      readTime: '2 min read',
      icon: Icons.track_changes_rounded,
      explanation:
          'Submitting your application is only half the journey—verification can take a few days or several weeks. Saving your acknowledgment number lets you check whether your file is under review, approved, or waiting for a missing document.',
      exampleTitle: 'Sample Example: Responding to a Verification Query',
      exampleBody:
          'Two weeks after applying for an income certificate (fictional case), an applicant checks status using their receipt number and sees "Clearer address proof requested". Uploading a sharper utility bill right away completes the approval.',
      importantPoints: [
        'Save a screenshot or written copy of your application number immediately.',
        'Keep your registered mobile number active for SMS updates.',
        'Check status every 1–2 weeks instead of submitting duplicate applications.',
        'Download and back up your issued certificate or digital card once approved.',
      ],
      referenceMaterials: [
        LearningReferenceItem(
          term: 'Under Verification',
          summary: 'An officer or system is currently checking your submitted documents.',
        ),
        LearningReferenceItem(
          term: 'Query / Correction Raised',
          summary: 'A missing or unclear document needs to be re-uploaded before approval.',
        ),
        LearningReferenceItem(
          term: 'Disbursed / Issued',
          summary: 'Approval is complete and the benefit or certificate has been delivered.',
        ),
      ],
    ),
  ];
}
