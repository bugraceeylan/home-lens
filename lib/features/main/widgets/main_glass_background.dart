import 'package:flutter/material.dart';

/// Wallpaper behind the main shell so the tab bar can refract colour,
/// matching the liquid_glass_widgets catalog home.
class MainGlassBackground extends StatelessWidget {
  const MainGlassBackground({super.key});

  static const Color fill = Color(0xFF020715);

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: fill,
      child: Stack(
        children: [
          Positioned(
            top: -50,
            right: -100,
            child: _GlowBlob(
              size: 500,
              colors: [Color(0x5200FF88), Color(0x1A00E479), Color(0x00000000)],
            ),
          ),
          Positioned(
            top: 280,
            left: -100,
            child: _GlowBlob(
              size: 460,
              colors: [Color(0x2900E479), Color(0x0D6AF7BA), Color(0x00000000)],
            ),
          ),
          Positioned(
            bottom: -60,
            right: -40,
            child: _GlowBlob(
              size: 420,
              colors: [Color(0x2E2077FF), Color(0x0F4FC3F7), Color(0x00000000)],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  const _GlowBlob({required this.size, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: colors),
      ),
      child: SizedBox(width: size, height: size),
    );
  }
}
