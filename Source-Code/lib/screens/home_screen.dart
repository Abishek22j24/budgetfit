import 'package:flutter/material.dart';

import '../core/app_constants.dart';
import '../utils/responsive_padding.dart';
import '../widgets/app_tag_wrap.dart';
import '../widgets/brand_badge.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: Padding(
              padding: ResponsivePadding.screen(context),
              child: Card(
                elevation: 0,
                color: colorScheme.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: colorScheme.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const BrandBadge(
                        icon: Icons.account_balance_wallet_outlined,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        AppConstants.appName,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppConstants.appSubject,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppConstants.introDescription,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const AppTagWrap(items: _tags),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
