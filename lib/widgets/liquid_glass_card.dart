import 'dart:ui';
import 'package:flutter/material.dart';

class LiquidGlassCard extends StatelessWidget {
  const LiquidGlassCard({
    super.key,
    required this.child,
    this.borderRadius = 24,
    this.blurSigma = 32,
    this.saturation = 1.5,
  });

  final Widget child;
  final double borderRadius;
  final double blurSigma;
  final double saturation;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final overlay = isDark
        ? Colors.black.withOpacity(0.24)
        : Colors.white.withOpacity(0.12);
    final stroke = isDark
        ? Colors.white.withOpacity(0.08)
        : Colors.white.withOpacity(0.22);

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.compose(
          outer: ColorFilter.matrix(_saturate(saturation)),
          inner: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: overlay,
            border: Border.all(color: stroke, width: 1),
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: child,
        ),
      ),
    );
  }
}

List<double> _saturate(double s) {
  final r = 0.213 * (1 - s);
  final g = 0.715 * (1 - s);
  final b = 0.072 * (1 - s);
  return [
    r + s, g,     b,     0, 0,
    r,     g + s, b,     0, 0,
    r,     g,     b + s, 0, 0,
    0,     0,     0,     1, 0,
  ];
}
