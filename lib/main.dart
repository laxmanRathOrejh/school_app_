import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webperp_/ui/screen/splashscreen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          textTheme: GoogleFonts.unboundedTextTheme(),
          scaffoldBackgroundColor: const Color(0xFFF6F5F5),
        ),
        home: const SplashScreen());
  }
}
