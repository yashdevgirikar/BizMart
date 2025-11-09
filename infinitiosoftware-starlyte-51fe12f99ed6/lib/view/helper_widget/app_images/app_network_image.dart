import 'package:flutter/material.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class AppNetworkImage extends StatefulWidget {
  final String url;
  final double height;
  final double width;
  final Map<String, String>? headers;
  final BoxFit boxFit;

  const AppNetworkImage({
    super.key,
    required this.url,
    this.height = 200,
    this.width = 150,
    this.boxFit = BoxFit.cover,
    this.headers,
  });

  @override
  State<AppNetworkImage> createState() => _AppNetworkImageState();
}

class _AppNetworkImageState extends State<AppNetworkImage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.grey300,
      child: Image.network(
        widget.url,
        width: widget.width,
        height: widget.height,
        headers: widget.headers,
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
