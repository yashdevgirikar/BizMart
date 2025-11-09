import 'package:flutter/material.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class AppTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final String? label;
  final TextInputType keyboardType;
  final Widget? suffixIcon;
  final FocusNode? focusNode;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onFieldSubmitted;
  final GestureTapCallback? onTap;
  final bool isPassword;
  final bool readOnly;
  final int maxLines;
  final TextStyle style;
  final TextStyle hintstyle;
  RxBool isHidden = true.obs;

  AppTextfield({
    super.key,
    required this.controller,
    required this.hint,
    this.label,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.focusNode,
    this.validator,
    this.isPassword = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.onFieldSubmitted,
    this.onTap,
    this.style = const TextStyle(
      fontSize: 12,
      color: AppColors.black,
      fontWeight: FontWeight.w500,
      height: 20 / 14,
    ),
    this.hintstyle = const TextStyle(
      fontSize: 12,
      color: AppColors.black,
      fontWeight: FontWeight.w500,
      height: 20 / 14,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Theme(
        data: Theme.of(context).copyWith(
          textSelectionTheme: const TextSelectionThemeData(
            selectionColor: AppColors.onPrimary,
            selectionHandleColor: AppColors.primary,
            cursorColor: AppColors.primary,
          ),
        ),
        child: Obx(
          () => TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: isPassword.obs.value
                ? isHidden.value
                    ? true
                    : false
                : false,
            cursorColor: AppColors.primary,
            focusNode: focusNode,
            readOnly: readOnly,
            onTap: onTap,
            maxLines: maxLines,
            onFieldSubmitted: onFieldSubmitted,
            validator: validator ??
                (value) {
                  return null;
                },
            style: style,
            decoration: InputDecoration(
              fillColor: AppColors.grey300,
              filled: true,
              hintText: hint,
              hintStyle: hintstyle,
              labelText: label,
              labelStyle: hintstyle,
              floatingLabelStyle: hintstyle,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(8),
                // borderSide: const BorderSide(
                //   width: 2,
                //   color: AppColors.primary,
                // ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              suffixIcon: isPassword
                  ? GestureDetector(
                      onTap: () {
                        isHidden.value = !isHidden.value;
                      },
                      child: isHidden.value
                          ? const Icon(
                              Icons.visibility_outlined,
                            )
                          : const Icon(
                              Icons.visibility_off_outlined,
                            ),
                    )
                  : suffixIcon,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
                // borderSide: const BorderSide(
                //   color: AppColors.onPrimary,
                // ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
