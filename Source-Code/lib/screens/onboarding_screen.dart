import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/app_settings_provider.dart';
import '../routes/app_routes.dart';
import '../services/app_localizations.dart';
import '../theme/app_colors.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.badgeLabel,
    required this.title,
    required this.description,
    required this.icon,
    required this.secondaryIcon,
    required this.highlights,
    required this.gradientColors,
  });

  final String badgeLabel;
  final String title;
  final String description;
  final IconData icon;
  final IconData secondaryIcon;
  final List<String> highlights;
  final List<Color> gradientColors;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  List<_OnboardingPageData> _buildPages(AppStrings l10n) => [
    _OnboardingPageData(
      badgeLabel: l10n.onboard1Badge,
      title: l10n.onboard1Title,
      description: l10n.onboard1Desc,
      icon: Icons.account_balance_rounded,
      secondaryIcon: Icons.verified_rounded,
      highlights: [
        l10n.t('Key benefits', 'முக்கியப் பயன்கள்'),
        l10n.t('Who can apply', 'யார் விண்ணப்பிக்கலாம்'),
        l10n.t('Document list', 'ஆவணப் பட்டியல்'),
      ],
      gradientColors: const [AppColors.primaryBlue, AppColors.accentSky],
    ),
    _OnboardingPageData(
      badgeLabel: l10n.onboard2Badge,
      title: l10n.onboard2Title,
      description: l10n.onboard2Desc,
      icon: Icons.format_list_numbered_rounded,
      secondaryIcon: Icons.lightbulb_outline_rounded,
      highlights: [
        l10n.t('Clear steps', 'தெளிவான படிகள்'),
        l10n.t('Simple examples', 'எளிய எடுத்துக்காட்டுகள்'),
        l10n.t('Check progress', 'முன்னேற்றத்தைக் காண்க'),
      ],
      gradientColors: const [AppColors.accentSky, AppColors.housingIndigo],
    ),
    _OnboardingPageData(
      badgeLabel: l10n.onboard3Badge,
      title: l10n.onboard3Title,
      description: l10n.onboard3Desc,
      icon: Icons.quiz_rounded,
      secondaryIcon: Icons.emoji_events_outlined,
      highlights: [
        l10n.t('Quick quizzes', 'விரைவு வினாடி வினா'),
        l10n.t('Instant tips', 'உடனடி குறிப்புகள்'),
        l10n.t('Offline reference', 'ஆஃப்லைன் குறிப்பு'),
      ],
      gradientColors: const [AppColors.primaryBlueDark, AppColors.primaryBlue],
    ),
  ];

  bool get _isLastPage => _currentIndex == 2;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    await context.read<AppSettingsProvider>().completeOnboarding();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  void _nextPage() {
    if (_isLastPage) {
      _finishOnboarding();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final pages = _buildPages(l10n);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
              child: Row(
                children: [
                  Text(
                    l10n.onboardingHeader,
                    style: textTheme.titleSmall?.copyWith(color: colors.primary),
                  ),
                  const Spacer(),
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _isLastPage ? 0.0 : 1.0,
                    child: IgnorePointer(
                      ignoring: _isLastPage,
                      child: TextButton(
                        onPressed: _finishOnboarding,
                        child: Text(l10n.skip),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) => _OnboardingSlide(data: pages[index]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(pages.length, (index) {
                      final isActive = index == _currentIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isActive ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive ? colors.primary : colors.outline,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _nextPage,
                      icon: Text(_isLastPage ? l10n.continueText : l10n.next),
                      label: Icon(
                        _isLastPage ? Icons.check_rounded : Icons.arrow_forward_rounded,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({required this.data});

  final _OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (constraints.maxHeight - 24).clamp(0, double.infinity),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 196,
                  height: 196,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: data.gradientColors,
                    ),
                    borderRadius: BorderRadius.circular(44),
                    boxShadow: [
                      BoxShadow(
                        color: data.gradientColors.first.withValues(alpha: 0.25),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned(
                        top: -18,
                        right: -18,
                        child: Container(
                          width: 84,
                          height: 84,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -24,
                        left: -20,
                        child: Container(
                          width: 78,
                          height: 78,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Icon(data.icon, size: 78, color: Colors.white),
                      Positioned(
                        right: 26,
                        bottom: 26,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            data.secondaryIcon,
                            size: 22,
                            color: data.gradientColors.first,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    data.badgeLabel,
                    style: textTheme.labelSmall?.copyWith(
                      color: colors.primary,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  data.title,
                  textAlign: TextAlign.center,
                  style: textTheme.headlineMedium?.copyWith(fontSize: 26),
                ),
                const SizedBox(height: 12),
                Text(
                  data.description,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: data.highlights
                      .map(
                        (label) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: colors.surface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Theme.of(context).dividerColor),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_circle_rounded, size: 16, color: colors.primary),
                              const SizedBox(width: 6),
                              Text(label, style: textTheme.labelMedium),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
