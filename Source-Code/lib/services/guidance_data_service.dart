import 'package:material_ui/material_ui.dart';

import '../routes/app_routes.dart';
import '../models/guidance_step.dart';

/// Complete 5-stage journey explaining how to go from learning about a
/// government scheme to submitting and tracking an application.
abstract final class GuidanceDataService {
  static const String generalJourneyId = 'journey-general-5-stage';

  static const List<GuidanceStage> stages = [
    GuidanceStage(
      stageNumber: 1,
      title: 'Understand the scheme',
      subtitle: 'Read the overview, purpose & benefits',
      description:
          'Start by reading a plain-language summary of what the scheme offers, who runs it, any fees involved, and how long approval normally takes.',
      tip: 'Compare similar schemes in the same category before choosing one.',
      checklist: [
        'Read the scheme overview and purpose',
        'Check the main benefit and timeline',
        'Note whether the process is online, in-person, or both',
      ],
      icon: Icons.menu_book_rounded,
      actionLabel: 'Browse categories',
      actionRoute: AppRoutes.categories,
    ),
    GuidanceStage(
      stageNumber: 2,
      title: 'Check your eligibility',
      subtitle: 'Confirm age, income, occupation & location',
      description:
          'Make sure you meet all published rules before spending time on paperwork. Look at simple examples to double-check edge cases.',
      tip: 'If unsure about one condition, ask at the nearest public helpdesk first.',
      checklist: [
        'Verify minimum and maximum age rules',
        'Confirm household income falls within the limit',
        'Check occupation, residency, and other conditions',
      ],
      icon: Icons.checklist_rounded,
      actionLabel: 'Open eligibility guide',
      actionRoute: AppRoutes.eligibility,
    ),
    GuidanceStage(
      stageNumber: 3,
      title: 'Prepare required documents',
      subtitle: 'Gather originals and clear scans',
      description:
          'Collect every listed document in advance. Make sure your full name, date of birth, and address match word-for-word across all papers.',
      tip: 'Keep a single folder on your phone or desk with labeled copies.',
      checklist: [
        'Collect photo ID, address proof, and income certificate',
        'Check that names and spellings match on every paper',
        'Keep clear scans or photocopies ready (plus originals for office visits)',
      ],
      icon: Icons.folder_copy_outlined,
      actionLabel: 'Open documents guide',
      actionRoute: AppRoutes.documents,
    ),
    GuidanceStage(
      stageNumber: 4,
      title: 'Submit your application',
      subtitle: 'Complete the form carefully & review',
      description:
          'Apply only through the official portal or authorized service office. Fill each field slowly, review every uploaded file, and submit before the deadline.',
      tip: 'Never share OTPs or pay extra unofficial fees to middlemen.',
      checklist: [
        'Open the official website or visit an authorized center',
        'Enter details exactly as printed on your ID proof',
        'Double-check uploads and pay only the official statutory fee',
      ],
      icon: Icons.send_rounded,
      actionLabel: 'Online & offline guide',
      actionRoute: AppRoutes.applicationGuidance,
    ),
    GuidanceStage(
      stageNumber: 5,
      title: 'Save receipt & track status',
      subtitle: 'Follow up until final approval',
      description:
          'Right after submitting, write down or screenshot your acknowledgment number. Use it to check verification progress and download your final certificate or card.',
      tip: 'Keep your registered phone number active for SMS updates.',
      checklist: [
        'Save the application or acknowledgment number safely',
        'Check status periodically using the official tracking link',
        'Respond quickly if verification officers ask for a missing copy',
      ],
      icon: Icons.track_changes_rounded,
    ),
  ];
}
