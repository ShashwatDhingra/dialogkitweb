import 'package:dialog_kit_web/landing.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const DialogKitApp());
}

class DialogKitApp extends StatelessWidget {
  const DialogKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dialog Kit - Flutter Package',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.outfitTextTheme(),
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF60A5FA),
          secondary: Color(0xFFA78BFA),
          surface: Color(0xFF0F172A),
          background: Color(0xFF1A1A2E),
          onBackground: Color(0xFFE2E8F0),
        ),
        fontFamily: 'SF Pro Display',
      ),
      home: const DialogKitLanding(),
    );
  }
}
