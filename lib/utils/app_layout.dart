import 'dart:math' as math;

import 'package:flutter/widgets.dart';

abstract final class AppLayout {
  static const minHorizontalPadding = 24.0;
  static const maxContentWidth = 600.0;

  static EdgeInsets pagePadding(BuildContext context) {
    final horizontalPadding = math.max(
      minHorizontalPadding,
      (MediaQuery.sizeOf(context).width - maxContentWidth) / 2,
    );

    return EdgeInsets.fromLTRB(horizontalPadding, 8, horizontalPadding, 24);
  }
}
