import 'package:flutter/material.dart';
import 'package:home_lens/core/extensions/app_padding_ext.dart';
import 'package:home_lens/core/extensions/size_config_ext.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    required this.width,
    required this.height,
    super.key,
    this.child,
    this.color,
    this.padding,
    this.margin,
    this.alignment,
    this.foregroundDecoration,
    this.constraints,
    this.transform,
    this.transformAlignment,
    this.clipBehavior = Clip.none,
    this.onTap, // Added onTap
    // Decoration properties
    this.borderRadius,
    this.onlyTopRadius = false,
    this.onlyBottomRadius = false,
    this.topLeftRadius,
    this.topRightRadius,
    this.bottomLeftRadius,
    this.bottomRightRadius,
    this.border,
    this.enableBoxShadow = false,
    this.shadowColor = const Color(0x26000000),
    this.customBoxShadow,
    this.gradient,
    this.image,
    this.shape = BoxShape.rectangle,
    this.h = 0,
    this.v = 0,
    this.enforceMinTapTarget = true,
  });
  final double? width;
  final double? height;
  final Widget? child;
  final Color? color;
  final Decoration? foregroundDecoration;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry? alignment;
  final BoxConstraints? constraints;
  final Matrix4? transform;
  final AlignmentGeometry? transformAlignment;
  final Clip clipBehavior;
  final VoidCallback? onTap; // Added onTap

  // Decoration properties, simplified for ease of use
  final double? borderRadius;
  final bool onlyTopRadius;
  final bool onlyBottomRadius;
  final double? topLeftRadius;
  final double? topRightRadius;
  final double? bottomLeftRadius;
  final double? bottomRightRadius;
  final BoxBorder? border;
  final bool enableBoxShadow;
  final Color shadowColor;
  final List<BoxShadow>? customBoxShadow;
  final Gradient? gradient;
  final DecorationImage? image;
  final BoxShape shape;
  final double h;
  final double v;

  /// [onTap] varken kutuyu Apple HIG asgari dokunma hedefi (44pt) altına
  /// düşürmez. `height: 0.06` iPhone SE (568pt) üzerinde 34pt veriyordu.
  ///
  /// Bilinçli olarak daha küçük bir dokunma alanı gerekiyorsa `false` verin.
  final bool enforceMinTapTarget;

  /// Apple Human Interface Guidelines — asgari dokunma hedefi.
  static const double minTapTarget = 44;

  BoxConstraints? get _effectiveConstraints {
    if (onTap == null || !enforceMinTapTarget) return constraints;
    // Daire rozetler/avatarlar oranı bozulmasın diye muaf.
    if (shape == BoxShape.circle) return constraints;
    final base = constraints ?? const BoxConstraints();
    if (base.minHeight >= minTapTarget) return base;
    return base.copyWith(
      minHeight: minTapTarget,
      maxHeight: base.maxHeight < minTapTarget ? minTapTarget : base.maxHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final effectiveBorderRadius = _buildBorderRadius();

    final containerWidget = Container(
      width: width?.w(),
      height: height?.h(),
      padding: padding,
      margin: margin,
      alignment: alignment,
      constraints: _effectiveConstraints,
      transform: transform,
      transformAlignment: transformAlignment,
      clipBehavior: clipBehavior,
      foregroundDecoration: foregroundDecoration,
      decoration: BoxDecoration(
        color: color,
        borderRadius: effectiveBorderRadius,
        border: border,
        boxShadow: _buildBoxShadow(),
        gradient: gradient,
        image: image,
        shape: shape,
      ),
      child: child,
    ).symmetric(h: h, v: v);

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: effectiveBorderRadius,
          child: containerWidget,
        ),
      );
    }

    return containerWidget;
  }

  List<BoxShadow>? _buildBoxShadow() {
    if (customBoxShadow != null) {
      return customBoxShadow;
    }
    if (enableBoxShadow) {
      return [BoxShadow(color: shadowColor, blurRadius: 4)];
    }
    return null;
  }

  BorderRadius? _buildBorderRadius() {
    if (shape == BoxShape.circle) {
      return null;
    }
    if (borderRadius != null) {
      return BorderRadius.circular(borderRadius!);
    }
    if (onlyTopRadius) {
      return BorderRadius.only(
        topLeft: Radius.circular(topLeftRadius ?? topRightRadius ?? 0),
        topRight: Radius.circular(topRightRadius ?? topLeftRadius ?? 0),
      );
    }
    if (onlyBottomRadius) {
      return BorderRadius.only(
        bottomLeft: Radius.circular(bottomLeftRadius ?? bottomRightRadius ?? 0),
        bottomRight: Radius.circular(
          bottomRightRadius ?? bottomLeftRadius ?? 0,
        ),
      );
    }
    if (topLeftRadius != null ||
        topRightRadius != null ||
        bottomLeftRadius != null ||
        bottomRightRadius != null) {
      return BorderRadius.only(
        topLeft: Radius.circular(topLeftRadius ?? 0),
        topRight: Radius.circular(topRightRadius ?? 0),
        bottomLeft: Radius.circular(bottomLeftRadius ?? 0),
        bottomRight: Radius.circular(bottomRightRadius ?? 0),
      );
    }
    return null;
  }
}
