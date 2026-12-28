import 'package:flutter/widgets.dart';

import '../theme/app_spacing.dart';

class ResponsivePadding {
  const ResponsivePadding._();

  static EdgeInsets screen(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) {
      return const EdgeInsets.all(AppSpacing.xxl);
    }
    return const EdgeInsets.all(AppSpacing.lg);
  }
}
