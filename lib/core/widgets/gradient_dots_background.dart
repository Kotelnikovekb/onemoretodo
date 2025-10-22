import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class SoftBlobsBackdrop extends StatelessWidget {
  const SoftBlobsBackdrop({
    super.key,
    this.child,
    this.baseColor = Colors.white,
    this.opacity = 1.0
  });

  final Widget? child;
  final Color baseColor;
  final double opacity;
  static const Size design = Size(375, 812);

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity.clamp(0.0, 1.0),
      child: LayoutBuilder(
        builder: (_, c) {
          final sx = c.maxWidth / design.width;
          final sy = c.maxHeight / design.height;
          double scale(double v) => v * ((sx + sy) / 2);


          Positioned blob({
            required double cx, required double cy,
            required double rTarget, required double blurTarget,
            required Color color, required double alphaTarget, // 0..1
          }) {
            final r = scale(rTarget);
            final a = (alphaTarget).clamp(0, 1.0);
            final left = cx * sx - r;
            final top  = cy * sy - r;
            final size = r * 2;

            if (size <= 0.0) {
              return const Positioned(left: 0, top: 0, width: 0, height: 0, child: SizedBox.shrink());
            }

            return Positioned(
              left: left, top: top, width: size, height: size,
              child: ImageFiltered(
                imageFilter: ui.ImageFilter.blur(
                  sigmaX: scale(blurTarget),
                  sigmaY: scale(blurTarget),
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        color.withOpacity(a.toDouble()),
                        color.withOpacity(0.0),
                      ],
                      stops: const [0.0, 1.0],
                    ),
                  ),
                ),
              ),
            );
          }

          return Stack(
            children: [
              Positioned.fill(child: ColoredBox(color: baseColor)),

              blob(
                cx: 363, cy: 262, rTarget: 60, blurTarget: 40,
                color: const Color(0xFF2555FF), alphaTarget: 0.80,
              ),
              blob(
                cx: 105, cy: 453, rTarget: 55, blurTarget: 40,
                color: const Color(0xFF46BDF0), alphaTarget: 0.70,
              ),
              blob(
                cx: 269, cy: 796, rTarget: 55, blurTarget: 40,
                color: const Color(0xFFF0B646), alphaTarget: 0.70,
              ),
              blob(
                cx: 20,  cy: 161, rTarget: 65, blurTarget: 40,
                color: const Color(0xFF46F080), alphaTarget: 0.70,
              ),
              blob(
                cx: 298, cy: 35,  rTarget: 65, blurTarget: 40,
                color: const Color(0xFFEDF046), alphaTarget: 0.80,
              ),
              if (child != null) Positioned.fill(child: child!),
            ],
          );
        },
      ),
    );
  }
}