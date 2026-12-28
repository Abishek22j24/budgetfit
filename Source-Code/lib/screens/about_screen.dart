import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_spacing.dart';
import '../utils/responsive_padding.dart';
import '../widgets/app_tag_wrap.dart';
import '../widgets/brand_badge.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const List<AppTagItem> _tags = [
    AppTagItem(
      icon: Icons.category_outlined,
      label: AppConstants.appDomain,
    ),
    AppTagItem(
      icon: Icons.currency_rupee,
      label: AppConstants.currencyLabel,
    ),
    AppTagItem(
      icon: Icons.palette_outlined,
      label: AppConstants.designLabel,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: ResponsivePadding.screen(context),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppConstants.maxContentWidth,
          ),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BrandBadge(
                    icon: Icons.account_balance_wallet_outlined,
                  ),
                  const SizedBox(height: AppSpacing.lg - 4),
                  Text(
                    AppConstants.appName,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    AppConstants.appSubject,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    AppConstants.introDescription,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  const AppTagWrap(items: _tags),
                  const SizedBox(height: AppSpacing.lg),
                  const Divider(),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'All ratios are calculated directly from the household '
                    'income and food expenses you enter. Any interpretation '
                    'shown by the app is illustrative only.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
