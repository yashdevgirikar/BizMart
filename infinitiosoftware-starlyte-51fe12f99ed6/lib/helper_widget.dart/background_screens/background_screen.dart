import 'package:flutter/material.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class BackgroundScreen extends StatelessWidget {
  final List<double> stops;
  const BackgroundScreen({super.key, required this.stops});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: stops,
          // colors: const [
          //   Color.fromRGBO(6, 6, 6, 1),
          //   Color.fromRGBO(0, 50, 102, 1),
          // ],
          // colors: const [
          //   Color.fromRGBO(250, 249, 248, 1),
          //   Color.fromRGBO(248, 161, 103, 1),
          // ],
          // colors: const [
          //   Color(0xFFFAF9F8), // Soft cream
          //   Color(0xFFF8A167), // Peachy orange
          // ],
          colors: const [
            AppColors.grey300, // Soft cream
            AppColors.grey300, // Peachy orange
          ],
        ),
      ),
      // child: SvgPicture.asset(
      //   AppAssets.bgSvg,
      // ),
    );
  }
}
