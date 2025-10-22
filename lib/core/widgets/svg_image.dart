import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgImage extends StatelessWidget {
  final String patch;
  const SvgImage(this.patch, {super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(patch);
  }
}
