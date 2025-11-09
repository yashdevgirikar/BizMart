// ignore_for_file: dead_code

import 'package:get/get.dart';
import 'package:starlyte/resources/app_assets/app_assets.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/helper_widget.dart/background_screens/background_screen.dart';
import 'package:flutter/material.dart';
import 'package:starlyte/view/home_screen/home_screen.dart';
import 'package:starlyte/view/login_screens/login_screen.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  AuthController authController = Get.put(AuthController());
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      isLoggedIn();
    });
  }

  isLoggedIn() async {

    // bool? result = await authController.isLogedIn();
    bool result = true;
    if (result == true) {
      AppRoute.offAll(page: const HomeScreen());
    } else {
      AppRoute.offAll(page: const LoginScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    // double height = MediaQuery.of(context).size.height;
    // double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            const BackgroundScreen(stops: [00, 0.5]),
            Center(
              child: Image.asset(
                AppAssets.appLogo,
                //fit: BoxFit.cover,
                height: 250,
                width: 250,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
