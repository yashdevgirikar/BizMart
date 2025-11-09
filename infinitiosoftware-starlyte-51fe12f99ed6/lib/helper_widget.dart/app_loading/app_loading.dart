import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:flutter/material.dart';

class AppLoading {
  static void showLoading(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: AppColors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Utils.loader(size: 40),
        ),
      ),
      barrierDismissible: false,
    );
  }

  static Widget showLoadingWidget(BuildContext context) {
    return Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: AppColors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Utils.loader(size: 40),
        ),
    );
  }
}
