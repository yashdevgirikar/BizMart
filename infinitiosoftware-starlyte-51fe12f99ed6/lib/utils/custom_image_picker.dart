import 'dart:developer';

import 'package:image_picker/image_picker.dart';

class CustomImagePicker {
  static Future<XFile?> pickImage({
    ImageSource source = ImageSource.gallery,
  }) async {
    XFile? file = await ImagePicker().pickImage(
      source: source,
      imageQuality: 20,
    );
    if (file != null) {
      log("${file.length()}");
    }
    return file;
  }

  static Future<List<XFile>> pickMultipleImages({
    ImageSource source = ImageSource.gallery,
  }) async {
    List<XFile> files = await ImagePicker().pickMultiImage(
      imageQuality: 20,
    );
    return files;
  }
}
