import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class AppTheme {
  // Static Method
  static ThemeData lightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppColors.dangerBg,
      splashColor: Colors.transparent,
      textTheme: TextTheme(
        displayLarge: GoogleFonts.dmSans(
          fontSize: 40,
        ),
      ),
    );
  }

  // Static Variable
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
  );
}
