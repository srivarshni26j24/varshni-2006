import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/bookmark_provider.dart';
import '../routes/app_routes.dart';
import '../services/faq_data_service.dart';

class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bookmarks = context.watch<BookmarkProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Reference'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          Text(
            'Your saved guides, display options, and helpful answers.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 14),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.bookmarks_rounded, color: colors.primary),
              ),
              title: Text('Saved schemes & services', style: textTheme.titleSmall),
              subtitle: Text('${bookmarks.totalSavedCount} saved for offline viewing'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.savedItems),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.school_outlined, color: colors.primary),
              ),
              title: Text('Learning hub', style: textTheme.titleSmall),
              subtitle: const Text('Topic lessons, examples & reference notes'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.learning),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.route_rounded, color: colors.primary),
              ),
              title: Text('Step-by-step application guide', style: textTheme.titleSmall),
              subtitle: const Text('Track all 5 stages from learning to submission'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.guidance),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.lightbulb_outline_rounded, color: colors.primary),
              ),
              title: Text('Practical real-life examples', style: textTheme.titleSmall),
              subtitle: const Text('Fictional eligibility, document & application demos'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.examples),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.language_rounded, color: colors.primary),
              ),
              title: Text('Online & offline application guide', style: textTheme.titleSmall),
              subtitle: const Text('Step-by-step instructions & verified portals'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.applicationGuidance),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.folder_copy_outlined, color: colors.primary),
              ),
              title: Text('Required documents guide', style: textTheme.titleSmall),
              subtitle: const Text('Why needed, where to get & how to prepare'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.documents),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.checklist_rounded, color: colors.primary),
              ),
              title: Text('Eligibility information guide', style: textTheme.titleSmall),
              subtitle: const Text('Age, income, occupation, location & examples'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.eligibility),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.text_fields_rounded, color: colors.primary),
              ),
              title: Text('Theme & text size', style: textTheme.titleSmall),
              subtitle: const Text('Switch colors or enlarge text for easier reading'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.primary),
              onTap: () => Navigator.of(context).pushNamed(AppRoutes.settings),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Helpful questions & answers',
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.faq),
                child: const Text('All FAQs'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...FaqDataService.faqs.take(5).map(
            (faq) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  shape: const Border(),
                  collapsedShape: const Border(),
                  iconColor: colors.primary,
                  collapsedIconColor: colors.primary,
                  tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  title: Text(faq.question, style: textTheme.titleSmall),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      faq.topic,
                      style: textTheme.labelSmall?.copyWith(color: colors.primary),
                    ),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        faq.answer,
                        style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
