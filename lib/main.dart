import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stadion_go_app/navigation/main_navigation.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainNavigation(),
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFFFFFFF),
        textTheme: GoogleFonts.interTextTheme(),
        appBarTheme: AppBarTheme(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Color(0xFFFFFFFF),
          surfaceTintColor: Colors.transparent,
        ),
      ),
    );
  }
}
