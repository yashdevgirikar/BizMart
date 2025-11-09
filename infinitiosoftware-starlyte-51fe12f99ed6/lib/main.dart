import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/resources/languages/languages.dart';
import 'package:starlyte/view/login_screens/splash_screen.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AuthController());
    return GetMaterialApp(
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1),
          ),
          child: child!,
        );
      },
      translations: Languages(),
      locale: const Locale("en", "US"),
      fallbackLocale: const Locale("en", "US"),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
