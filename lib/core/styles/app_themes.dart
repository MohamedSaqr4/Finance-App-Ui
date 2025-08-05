import 'package:ecommerce/core/styles/app_colors.dart';
import 'package:ecommerce/core/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes {
  static final lightTheme = ThemeData(
      primaryColor: AppColors.primary,
    
      scaffoldBackgroundColor: AppColors.white,
      fontFamily: GoogleFonts.ubuntu().fontFamily,
      textTheme: TextTheme(
        titleLarge: AppTextStyles.heading,
        titleMedium: AppTextStyles.subtitle,
      ),
      buttonTheme: const ButtonThemeData(
        buttonColor: AppColors.primary,
      ));
}
