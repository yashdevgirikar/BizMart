import 'package:get/get.dart';
import 'package:starlyte/resources/app_assets/app_assets.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/view/login_screens/login_screen.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/home/home_controller.dart';
import 'package:starlyte/view_model/profile/profile_controller.dart';

class CustomAppBar extends StatefulWidget {
  const CustomAppBar({super.key});

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  HomeController homeController = Get.put(HomeController());
  ProfileController profileController = Get.put(ProfileController());
  @override
  void initState() {
    super.initState();
  }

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
          Image.asset(
            AppAssets.appLogo,
            height: 30,
            width: 30,
          ),
          const SizedBox(
            width: 10,
          ),
          CustomText.heading16700(
            text: "Starlyte",
            color: AppColors.black,
          ),
          const Spacer(),
          // GestureDetector(
          //   onTap: () {},
          //   child: const Icon(
          //     Icons.favorite_border,
          //     size: 20,
          //   ),
          // ),
          const SizedBox(
            width: 10,
          ),
          GestureDetector(
            onTap: () async {
              if (await Get.put(AuthController()).isLogedIn()) {
                homeController.setBottomNavIndex = 4;
              } else {
                AppRoute.to(page: LoginScreen());
              }
            },
            child: Obx(
              () => CircleAvatar(
                radius: 20,
                foregroundImage: profileController.profilePicture.value != null
                    ? FileImage(
                        profileController.profilePicture.value!,
                      )
                    : const AssetImage(AppAssets.profilePicture),
              ),
            ),
          )
        ],
      ),
    );
  }
}
