import 'package:flutter/material.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class AppDatePicker {
  static Future datePicker({
    required BuildContext context,
    required DateTime startDate,
    required DateTime initialDate,
    required DateTime lastDate,
  }) async {
    DateTime? dt = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: startDate,
      lastDate: lastDate,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme(
              brightness: Brightness.dark,
              primary: AppColors.primary,
              secondary: AppColors.black,
              surface: AppColors.white,
              error: AppColors.error,
              onError: AppColors.error,
              onSurface: AppColors.primary,
              onPrimary: AppColors.onPrimary,
              onSecondary: AppColors.black,
            ),
            inputDecorationTheme: const InputDecorationTheme(
              border: InputBorder.none, // Hides the input field
            ),
          ),
          child: child!,
        );
      },
    );
    return dt;
  }
}
