import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../routes/app_routes.dart';
import '../widgets/benivo_logo.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: (constraints.maxHeight - 40).clamp(0, double.infinity),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const BenivoLogo(size: 84),
                          const SizedBox(height: 20),
                          Text(
                            'Welcome to ${AppConstants.appName}',
                            textAlign: TextAlign.center,
                            style: textTheme.headlineMedium?.copyWith(fontSize: 28),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppConstants.appTagline,
                            textAlign: TextAlign.center,
                            style: textTheme.titleMedium?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Clear, step-by-step explanations to help everyone navigate government schemes and public services with confidence.',
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 24),
                          const _WelcomeHighlightCard(
                            icon: Icons.account_balance_outlined,
                            title: 'Understand schemes clearly',
                            subtitle: 'See benefits and eligibility in plain language.',
                          ),
                          const SizedBox(height: 10),
                          const _WelcomeHighlightCard(
                            icon: Icons.folder_copy_outlined,
                            title: 'Prepare documents with ease',
                            subtitle: 'Check off required papers and application steps.',
                          ),
                          const SizedBox(height: 10),
                          const _WelcomeHighlightCard(
                            icon: Icons.offline_pin_outlined,
                            title: 'Access guides offline',
                            subtitle: 'Save important procedures to view anytime.',
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                      },
                      icon: const Text('Get Started'),
                      label: const Icon(Icons.arrow_forward_rounded),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Simple • Clear • Built for all age groups',
                    style: textTheme.bodySmall,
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

class _WelcomeHighlightCard extends StatelessWidget {
  const _WelcomeHighlightCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: colors.primary, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(subtitle, style: textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
