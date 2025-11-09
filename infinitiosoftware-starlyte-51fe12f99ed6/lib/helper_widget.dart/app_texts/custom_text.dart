import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/helper_widget.dart/app_texts/app_text.dart';
import 'package:flutter/material.dart';

class CustomText {
  static Widget heading16700({
    required String text,
    Color color = AppColors.white,
  }) {
    return AppText(
      text: text,
      fontSize: 16,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static Widget heading16500({
    required String text,
    Color color = AppColors.white,
  }) {
    return AppText(
      text: text,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static Widget heading12600({
    required String text,
    Color color = AppColors.white,
  }) {
    return AppText(
      text: text,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static Widget heading12500({
    required String text,
    Color color = AppColors.white,
  }) {
    return AppText(
      text: text,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static Widget body10500({
    required String text,
    Color color = AppColors.white,
  }) {
    return AppText(
      text: text,
      fontSize: 10,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static Widget body8500({
    required String text,
    Color color = AppColors.white,
  }) {
    return AppText(
      text: text,
      fontSize: 8,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static Widget body7400({
    required String text,
    Color color = AppColors.white,
  }) {
    return AppText(
      text: text,
      fontSize: 7,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }
}
