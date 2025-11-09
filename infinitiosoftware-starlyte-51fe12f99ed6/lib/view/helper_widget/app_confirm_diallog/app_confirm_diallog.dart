import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class AppConfirmDiallog {
  static showAppConfirmDiallog(
    BuildContext context, {
    required VoidCallback ok,
    required VoidCallback cancel,
    required String title,
  }) {
    Get.defaultDialog(
      onCancel: cancel,
      onConfirm: ok,
      middleText: title,
      middleTextStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
        //height: 16.94 / 14,
      ),
      titlePadding: const EdgeInsets.all(0),
      title: "",
      titleStyle: const TextStyle(
        fontSize: 0,
      ),
      backgroundColor: AppColors.white,
      buttonColor: AppColors.primary,
      contentPadding: const EdgeInsets.all(15),
    );
  }

  static void showFilePreview(File file) async {
    String filePath = file.path;

    // Show the preview dialog
    Get.dialog(
      AlertDialog(
        title: Row(
          children: [
            CustomText.heading16700(text: 'Preview'),
            const Spacer(),
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                alignment: Alignment.centerRight,
                child: Icon(
                  Icons.close,
                  size: 20,
                  color: AppColors.black,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.white,
        content:
            // filePath.isPDFFileName
            //     ? SizedBox(
            //         height: 400,
            //         width: double.infinity,
            //         child: PDFView(
            //           filePath: file.path,
            //           enableSwipe: true,
            //           swipeHorizontal: true,
            //           autoSpacing: true,
            //           pageFling: true,
            //           onPageChanged: (int? current, int? total) {},
            //           onViewCreated: (PDFViewController pdfViewController) {},
            //         ),
            //       )
            //     :
            filePath.isImageFileName ? Image.file(file) : const Text('File not supported for preview.'),
      ),
    );
  }
}
