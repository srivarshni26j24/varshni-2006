import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/bookmark_provider.dart';
import '../services/app_localizations.dart';
import '../theme/app_colors.dart';
import '../widgets/info_section_card.dart';
import '../widgets/step_tile.dart';

enum _ApplicationModeTab { online, offline }

class _VerifiedPortal {
  const _VerifiedPortal({
    required this.name,
    required this.url,
    required this.purpose,
    required this.badge,
  });

  final String name;
  final String url;
  final String purpose;
  final String badge;
}

class ApplicationGuidanceScreen extends StatefulWidget {
  const ApplicationGuidanceScreen({super.key});

  @override
  State<ApplicationGuidanceScreen> createState() => _ApplicationGuidanceScreenState();
}

class _ApplicationGuidanceScreenState extends State<ApplicationGuidanceScreen> {
  _ApplicationModeTab _selectedTab = _ApplicationModeTab.online;

  static const String _onlineTrackerKey = 'apply-guide-online';
  static const String _offlineTrackerKey = 'apply-guide-offline';

  static const List<String> _onlineSteps = [
    'Open only a verified official government website (check that the address ends with .gov or .gov.in).',
    'Register or sign in using your mobile number or official citizen ID and verify the OTP safely.',
    'Select the exact scheme or service category and read the eligibility summary once more.',
    'Fill in your name, date of birth, address, and bank details exactly as printed on your ID proof.',
    'Upload clear, readable PDF or JPG copies of each required document (check file-size limits).',
    'Review every field on the summary screen, submit the form, and pay only the listed statutory fee.',
    'Download or screenshot the acknowledgment number right away to track approval online.',
  ];

  static const List<String> _offlineSteps = [
    'Find the nearest authorized government office, municipal desk, or citizen service center.',
    'Carry both original documents and one clear set of photocopies inside a single folder.',
    'Ask the helpdesk counter for the latest printed application form (avoid outdated photocopies).',
    'Fill out the form neatly in block letters using a blue or black pen. Ask a staff member if unsure.',
    'Submit the signed form with photocopies and show originals when the officer checks your file.',
    'Pay only the official posted fee at the authorized counter and always collect a stamped receipt.',
    'Keep the receipt slip safe and note the expected date or SMS alert number to collect your approval.',
  ];

  static const List<_VerifiedPortal> _verifiedPortals = [
    _VerifiedPortal(
      name: 'National Portal of India',
      url: 'https://www.india.gov.in',
      purpose: 'Central gateway to official government ministries, notices, and citizen services.',
      badge: 'Verified',
    ),
    _VerifiedPortal(
      name: 'myScheme Portal',
      url: 'https://www.myscheme.gov.in',
      purpose: 'Official platform to discover government schemes and check eligibility criteria.',
      badge: 'Verified',
    ),
    _VerifiedPortal(
      name: 'National Government Services Portal',
      url: 'https://services.india.gov.in',
      purpose: 'Directory of verified online central and state citizen service procedures.',
      badge: 'Verified',
    ),
    _VerifiedPortal(
      name: 'DigiLocker',
      url: 'https://www.digilocker.gov.in',
      purpose: 'Official digital wallet to access and store verified certificates and IDs.',
      badge: 'Verified',
    ),
  ];

  Future<void> _copyUrl(String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied portal link: $url'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bookmarks = context.watch<BookmarkProvider>();
    final l10n = context.l10n;

    final isOnline = _selectedTab == _ApplicationModeTab.online;
    final steps = isOnline ? _onlineSteps : _offlineSteps;
    final trackerKey = isOnline ? _onlineTrackerKey : _offlineTrackerKey;
    final completed = bookmarks.completedStepCount(trackerKey, steps.length);
    final progress = steps.isEmpty ? 0.0 : completed / steps.length;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.titleApplyGuide)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 32),
        children: [
          // Header banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? const [Color(0xFF163D6E), Color(0xFF0E2A4D)]
                    : const [AppColors.primaryBlue, AppColors.primaryBlueDark],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ONLINE & OFFLINE GUIDE',
                  style: textTheme.labelSmall?.copyWith(
                    color: Colors.white70,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Apply safely, step by step.',
                  style: textTheme.headlineSmall?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  'Choose how you prefer to apply—from home online or in person at an authorized office.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Online / Offline mode toggle
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<_ApplicationModeTab>(
              segments: const [
                ButtonSegment(
                  value: _ApplicationModeTab.online,
                  icon: Icon(Icons.language_rounded),
                  label: Text('Online Process'),
                ),
                ButtonSegment(
                  value: _ApplicationModeTab.offline,
                  icon: Icon(Icons.apartment_rounded),
                  label: Text('Offline Process'),
                ),
              ],
              selected: {_selectedTab},
              onSelectionChanged: (selection) => setState(() => _selectedTab = selection.first),
            ),
          ),
          const SizedBox(height: 16),

          // Quick comparison card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: _ModeFact(
                      icon: isOnline ? Icons.wifi_rounded : Icons.support_agent_rounded,
                      label: isOnline ? 'What you need' : 'Best when',
                      value: isOnline
                          ? 'Phone/PC & clear scans'
                          : 'You want in-person help',
                    ),
                  ),
                  Container(width: 1, height: 42, color: Theme.of(context).dividerColor),
                  Expanded(
                    child: _ModeFact(
                      icon: Icons.verified_user_outlined,
                      label: 'Proof to keep',
                      value: isOnline
                          ? 'Digital receipt & ID'
                          : 'Stamped paper slip',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Step-by-step instructions card
          InfoSectionCard(
            title: isOnline ? 'Online application steps' : 'Offline (in-person) steps',
            icon: isOnline ? Icons.computer_rounded : Icons.domain_rounded,
            trailing: completed > 0
                ? TextButton(
                    onPressed: () => bookmarks.clearStepsFor(trackerKey),
                    child: const Text('Reset'),
                  )
                : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$completed of ${steps.length} steps completed',
                      style: textTheme.labelMedium?.copyWith(color: colors.primary),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: colors.surfaceContainerHighest,
                    color: AppColors.successGreen,
                  ),
                ),
                const SizedBox(height: 12),
                ...List.generate(
                  steps.length,
                  (index) => StepTile(
                    stepNumber: index + 1,
                    description: steps[index],
                    completed: bookmarks.isStepCompleted(trackerKey, index),
                    onToggle: () => bookmarks.toggleStep(trackerKey, index),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Safety tip banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.primaryContainer.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.shield_outlined, color: colors.primary, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Safety reminder: Never share your OTP, PIN, or banking password with anyone, and never pay unofficial extra fees.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Verified official government portals
          InfoSectionCard(
            title: 'Verified official portals',
            icon: Icons.public_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Use these verified Government of India portals to check notices or start official applications. State and local schemes may use separate .gov.in portals.',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                ..._verifiedPortals.map(
                  (portal) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: colors.outline.withValues(alpha: 0.6)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.successGreen.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.verified_rounded,
                              size: 20,
                              color: AppColors.successGreen,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(portal.name, style: textTheme.titleSmall),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.successGreen.withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        portal.badge,
                                        style: textTheme.labelSmall?.copyWith(
                                          color: AppColors.successGreen,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  portal.url,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(portal.purpose, style: textTheme.bodySmall),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Copy portal link',
                            onPressed: () => _copyUrl(portal.url),
                            icon: Icon(Icons.copy_rounded, size: 20, color: colors.primary),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeFact extends StatelessWidget {
  const _ModeFact({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Icon(icon, size: 20, color: colors.primary),
          const SizedBox(height: 4),
          Text(label, style: textTheme.labelSmall?.copyWith(color: colors.onSurfaceVariant)),
          const SizedBox(height: 2),
          Text(
            value,
            style: textTheme.bodySmall?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
