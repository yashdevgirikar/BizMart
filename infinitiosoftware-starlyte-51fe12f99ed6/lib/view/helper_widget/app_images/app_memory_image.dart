
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class AppMemoryImage extends StatefulWidget {
  final Uint8List data;
  final double height;
  final double width;
  final Map<String, String>? headers;
  final BoxFit boxFit;

  const AppMemoryImage({
    super.key,
    required this.data,
    this.height = 200,
    this.width = 150,
    this.boxFit = BoxFit.cover,
    this.headers,
  });

  @override
  State<AppMemoryImage> createState() => _AppMemoryImageState();
}

class _AppMemoryImageState extends State<AppMemoryImage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.grey300,
      child: Image.memory(
        widget.data,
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
