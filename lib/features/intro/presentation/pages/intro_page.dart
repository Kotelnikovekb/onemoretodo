import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onemoretodo/core/router/router.dart';

import '../widgets/animated_intro_backdrop.dart';
import '../widgets/intro_container.dart';
import '../widgets/login_card.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introIn;
  late final AnimationController _toLogin;
  late final AnimationController _loginOut;

  @override
  void initState() {
    super.initState();
    _introIn = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    _toLogin = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _loginOut = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void dispose() {
    _introIn.dispose();
    _toLogin.dispose();
    _loginOut.dispose();
    super.dispose();
  }

  void _startToLogin() {
    if (!_toLogin.isAnimating && !_toLogin.isCompleted) {
      _toLogin.forward();
    }
  }

  Future<void> onLoginSuccess() async {
    if (!_loginOut.isAnimating && !_loginOut.isCompleted) {
      await _loginOut.forward();
      Get.offAllNamed(ProjectRouter.MAIN);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_introIn, _toLogin, _loginOut]),
      builder: (context, _) {
        final introInT = CurvedAnimation(
          parent: _introIn,
          curve: Curves.easeOutCubic,
        ).value;
        final toLoginT = CurvedAnimation(
          parent: _toLogin,
          curve: Curves.easeInOutCubic,
        ).value;
        final loginOutT = CurvedAnimation(
          parent: _loginOut,
          curve: Curves.easeInOutCubic,
        ).value;

        const introEnterShift = 160.0;
        const introExitShift = 120.0;
        const loginEnterShift = 100.0;
        const loginExitShift = 120.0;

        final introOffsetY =
            (1 - introInT) * introEnterShift - toLoginT * introExitShift;
        final introOpacity = (introInT * (1 - toLoginT)).clamp(0.0, 1.0);

        final loginOffsetY =
            (1 - toLoginT) * loginEnterShift - loginOutT * loginExitShift;
        final loginOpacity = (toLoginT * (1 - loginOutT)).clamp(0.0, 1.0);

        return Stack(
          children: [
            const AnimatedIntroBackdrop(),

            Positioned.fill(
              child: SafeArea(
                child: IgnorePointer(
                  ignoring: toLoginT > 0.01,
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Transform.translate(
                      offset: Offset(0, introOffsetY),
                      child: Opacity(
                        opacity: introOpacity,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                          child: IntroContainer(onContinue: _startToLogin),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Builder(
              builder: (context) {
                final media = MediaQuery.of(context);
                final kb = media.viewInsets.bottom;
                final safeBottom = media.padding.bottom;
                final loginBottom = (kb > 0 ? kb : (safeBottom + 16));

                return AnimatedPositioned(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  left: 16,
                  right: 16,
                  bottom: loginBottom,
                  child: IgnorePointer(
                    ignoring: loginOpacity < 0.01,
                    child: Transform.translate(
                      offset: Offset(0, loginOffsetY),
                      child: Opacity(
                        opacity: loginOpacity,
                        child: LoginCard(onSuccess: onLoginSuccess),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
