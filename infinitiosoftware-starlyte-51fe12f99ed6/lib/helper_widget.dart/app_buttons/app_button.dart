import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget? title;
  final Color? color;
  final double? width;
  final double? height;

  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  const AppButton({
    super.key,
    this.onPressed,
    this.title,
    this.color = AppColors.primary,
    this.width,
    this.height = 50,
    this.padding = const EdgeInsets.all(10.0),
    this.borderRadius = const BorderRadius.all(
      Radius.circular(8),
    ),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius!,
          ),
        ),
        child: title,
      ),
    );
  }
}
