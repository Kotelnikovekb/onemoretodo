import 'package:flutter/material.dart';

import 'animated_soft_blobs_backdrop.dart';

class AnimatedIntroBackdrop extends StatefulWidget {
  const AnimatedIntroBackdrop({super.key});

  @override
  State<AnimatedIntroBackdrop> createState() => AnimatedIntroBackdropState();
}

class AnimatedIntroBackdropState extends State<AnimatedIntroBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  )..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        return SoftBlobsFrame(
          baseColor: Colors.white,
          progress: CurvedAnimation(
            parent: _c,
            curve: Curves.easeOutCubic,
          ).value,
        );
      },
    );
  }
}
