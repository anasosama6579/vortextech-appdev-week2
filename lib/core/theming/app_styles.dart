import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppStyles {
  AppStyles._();

  static const fontFamily = 'Roboto';

  static TextStyle get appBarTitle => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimary,
      );

  static TextStyle get buttonLabel => const TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      );

  static TextTheme textTheme({Color? color}) {
    final textColor = color ?? AppColors.onSurface;

    return TextTheme(
      headlineMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textColor,
      ),
      labelLarge: buttonLabel.copyWith(color: AppColors.onPrimary),
    );
  }

  static TextStyle completedTaskStyle(TextStyle? base) {
    return (base ?? textTheme().bodyLarge!).copyWith(
      decoration: TextDecoration.lineThrough,
      color: AppColors.onSurfaceMuted,
    );
  }

  static TextStyle emptyStateStyle(TextStyle? base) {
    return (base ?? textTheme().bodyMedium!).copyWith(
      color: AppColors.onSurfaceMuted,
      height: 1.5,
    );
  }
}
