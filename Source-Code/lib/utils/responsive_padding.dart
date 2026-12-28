import 'package:flutter/widgets.dart';

class ResponsivePadding {
  const ResponsivePadding._();

  static EdgeInsets screen(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) {
      return const EdgeInsets.all(32);
    }
    return const EdgeInsets.all(24);
  }
}
