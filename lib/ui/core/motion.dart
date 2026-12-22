
import 'package:flutter/material.dart';

class Motion {
  static const Curve curve = Curves.easeInOutCubic;

  static Duration duration(
    BuildContext context, {
    int milliseconds = 300,
  }) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Duration.zero;
    }

    return Duration(milliseconds: milliseconds);
  }

  static const Duration waktuKuis = Duration(seconds: 15);
}
