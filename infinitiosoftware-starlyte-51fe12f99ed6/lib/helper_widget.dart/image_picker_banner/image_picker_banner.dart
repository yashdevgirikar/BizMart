import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class ImagePickerBanner {
  Future<ImageSource?> pickImageFrom() async {
    ImageSource? imageSource;
    await Get.defaultDialog(
      title: "Profile Picture",
      titleStyle: const TextStyle(
        fontSize: 0,
      ),
      contentPadding: const EdgeInsets.all(0),
      titlePadding: const EdgeInsets.all(0),
      backgroundColor: AppColors.white,
      radius: 12,
      content: Container(
        height: 200,
        width: 282,
        padding: const EdgeInsets.only(
          bottom: 14,
          top: 24,
          left: 24,
          right: 24,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColors.white,
        ),
        child: Column(
          children: [
            CustomText.heading16700(
              text: "Pick Image From",
              color: AppColors.black,
            ),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        imageSource = ImageSource.camera;
                        Get.back();
                      },
                      icon: const Icon(
                        Icons.camera_alt_outlined,
                        color: AppColors.black,
                      ),
                      iconSize: 50,
                    ),
                    // const SizedBox(
                    //   height: 10,
                    // ),
                    CustomText.heading16500(
                      text: "Camera",
                      color: AppColors.black,
                    ),
                  ],
                ),
                const SizedBox(
                  width: 20,
                ),
                Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        imageSource = ImageSource.gallery;
                        Get.back();
                      },
                      icon: const Icon(
                        Icons.image_outlined,
                        color: AppColors.black,
                      ),
                      iconSize: 50,
                    ),
                    CustomText.heading16500(
                      text: "Gallery",
                      color: AppColors.black,
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
    return imageSource;
  }
}
