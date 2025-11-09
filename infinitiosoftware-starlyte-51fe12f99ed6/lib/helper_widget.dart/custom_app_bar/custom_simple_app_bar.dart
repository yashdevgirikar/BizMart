import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSimpleAppBar extends StatefulWidget {
  final String title;
  final IconData? icon;
  final bool isBackButton;
  final GestureTapCallback? onTap;
  const CustomSimpleAppBar({
    super.key,
    this.isBackButton = true,
    required this.title,
    this.icon,
    this.onTap,
  });

  @override
  State<CustomSimpleAppBar> createState() => _CustomSimpleAppBarState();
}

class _CustomSimpleAppBarState extends State<CustomSimpleAppBar> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      height: 60,
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(),
      child: Row(
        children: [
          (widget.isBackButton)
              ? Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 20,
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                  ],
                )
              : const SizedBox(),
          CustomText.heading16700(
            text: widget.title,
            color: AppColors.black,
          ),
          const Spacer(),
          (widget.icon != null)
              ? GestureDetector(
                  onTap: widget.onTap,
                  child: Icon(
                    widget.icon,
                    size: 20,
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
