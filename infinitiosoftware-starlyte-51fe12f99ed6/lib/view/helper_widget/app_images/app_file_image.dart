import 'dart:io';

import 'package:flutter/material.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class AppFileImage extends StatefulWidget {
  final File file;
  final double height;
  final double width;
  final Map<String, String>? headers;
  final BoxFit boxFit;

  const AppFileImage({
    super.key,
    required this.file,
    this.height = 200,
    this.width = 150,
    this.boxFit = BoxFit.cover,
    this.headers,
  });

  @override
  State<AppFileImage> createState() => _AppFileImageState();
}

class _AppFileImageState extends State<AppFileImage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.grey300,
      child: Image.file(
        widget.file,
        width: widget.width,
        height: widget.height,
        fit: widget.boxFit,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: widget.height,
            width: widget.width,
            color: AppColors.grey400,
            child: const Icon(
              Icons.image_not_supported_outlined,
              size: 20,
              color: AppColors.black,
            ),
          );
        },
      ),
    );
  }
}
