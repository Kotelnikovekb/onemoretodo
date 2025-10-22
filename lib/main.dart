import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/router/router.dart' show ProjectRouter;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: GoogleFonts.lexendDecaTextTheme().copyWith(
          titleLarge: GoogleFonts.lexendDeca(
            fontWeight: FontWeight.w600,
            fontSize: 24,
            height: 30 / 24,
            color: const Color(0xFF24252C),
          ),
        ),
      ),

      getPages: ProjectRouter.pages,
      initialRoute: ProjectRouter.INTRO,
    );
  }
}
