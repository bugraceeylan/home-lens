import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

abstract final class AppGlass {
  static const double toolbarHeight = 44;
  static const double subtitleToolbarHeight = 56;
  static const double buttonSize = 40;
  static const double buttonStretch = 0.15;

  static const settings = LiquidGlassSettings(
    glassColor: Color.fromRGBO(255, 255, 255, 0.08),
    thickness: 30,
    blur: 3,
    refractiveIndex: 1.59,
    chromaticAberration: 0.3,
  );

  static const buttonShape = LiquidRoundedSuperellipse(borderRadius: 20);

  static double contentTopInset(
    BuildContext context, {
    bool hasSubtitle = false,
  }) {
    return MediaQuery.paddingOf(context).top +
        (hasSubtitle ? subtitleToolbarHeight : toolbarHeight);
  }
}
