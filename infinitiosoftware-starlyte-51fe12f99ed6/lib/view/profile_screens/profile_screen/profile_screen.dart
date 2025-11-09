import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/model/auth/login_response_dto.dart';
import 'package:starlyte/model/user/user_dto.dart';
import 'package:starlyte/resources/app_assets/app_assets.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/custom_image_picker.dart';
import 'package:starlyte/view/address_screen/address_screen.dart';
import 'package:starlyte/view/helper_widget/app_confirm_diallog/app_confirm_diallog.dart';
import 'package:starlyte/view/order_screen/order_screen.dart';
import 'package:starlyte/view/seller_screens/seller_dashboard/seller_dashboard.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/home/home_controller.dart';
import 'package:starlyte/view_model/profile/profile_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // DataController dataController = Get.put(DataController());
  ProfileController profileController = Get.put(ProfileController());
  AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    if (profileController.profilePicture.value == null) {
      // profileController.getProfilePic();
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    UserDto userDto = authController.loginResponseDto.userDto ?? UserDto();
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Profile",
              // icon: Icons.help_outline_sharp,
              isBackButton: false,
              onTap: () {},
            ),
            const Divider(height: 1),
            Expanded(
              child: Container(
                width: width,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 0,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                ),
                child: ListView(
                  padding: const EdgeInsets.all(0),
                  physics: const ScrollPhysics(),
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.grey100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListView(
                        padding: const EdgeInsets.all(0),
                        physics: const ScrollPhysics(),
                        shrinkWrap: true,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    profilePicBanner();
                                  },
                                  child: Obx(
                                    () => CircleAvatar(
                                      radius: 30,
                                      foregroundImage: profileController.profilePicture.value != null
                                          ? FileImage(
                                              profileController.profilePicture.value!,
                                            )
                                          : const AssetImage(AppAssets.profilePicture),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText.heading16700(
                                      text: "${userDto.firstName ?? ""} ${userDto.lastName ?? ""}",
                                      color: AppColors.black,
                                    ),
                                    CustomText.heading12600(
                                      text: userDto.roles != null && userDto.roles!.isNotEmpty ? userDto.roles!.first : "",
                                      color: AppColors.black,
                                    ),
                                  ],
                                ),
                                // const Spacer(),
                                // IconButton(
                                //   onPressed: () {
                                //     AppRoute.to(page: const EditProfileScreen());
                                //   },
                                //   icon: const Icon(
                                //     Icons.edit,
                                //     size: 20,
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          _customListTile(
                            icon: const Icon(
                              Icons.call,
                              size: 20,
                            ),
                            title: userDto.mobileNumber ?? "",
                            color: AppColors.black,
                          ),
                          _customListTile(
                            icon: const Icon(
                              Icons.chat,
                              size: 20,
                            ),
                            title: userDto.email ?? "",
                            color: AppColors.black,
                          ),
                        ],
                      ),
                    ),
                    if (authController.loginResponseDto.userDto?.roles?.first == "SELLER")
                      Container(
                        margin: const EdgeInsets.only(top: 10),
                        child: _customListTile(
                          icon: const Icon(
                            Icons.sell_outlined,
                            color: AppColors.primary,
                            size: 20,
                          ),
                          title: "Seller Dashboard",
                          color: AppColors.black,
                          onTap: () {
                            AppRoute.to(page: const SellerDashboard());
                          },
                        ),
                      ),
                    const SizedBox(
                      height: 10,
                    ),
                    // _customListTile(
                    //   icon: const Icon(
                    //     Icons.favorite_border,
                    //     color: AppColors.primary,
                    //     size: 20,
                    //   ),
                    //   title: "Favorites",
                    //   color: AppColors.black,
                    //   onTap: () {
                    //     Get.put(HomeController()).setBottomNavIndex = 3;
                    //   },
                    // ),
                    // const SizedBox(
                    //   height: 10,
                    // ),
                    _customListTile(
                      icon: const Icon(
                        Icons.shopping_bag_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "My Orders",
                      color: AppColors.black,
                      onTap: () {
                        AppRoute.to(page: const OrderScreen());
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _customListTile(
                      icon: const Icon(
                        Icons.add_location_alt_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Addresses",
                      color: AppColors.black,
                      onTap: () {
                        AppRoute.to(
                            page: const AddressScreen(
                          isCheckOut: false,
                        ));
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _customListTile(
                      icon: const Icon(
                        Icons.payment,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Payments",
                      color: AppColors.black,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _customListTile(
                      icon: const Icon(
                        Icons.settings,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Settings",
                      color: AppColors.black,
                      onTap: () {},
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _customListTile(
                      onTap: () async {
                        AppConfirmDiallog.showAppConfirmDiallog(
                          context,
                          ok: () async {
                            SharedPreferences pref = await SharedPreferences.getInstance();
                            pref.clear();
                            authController.loginResponseDto = LoginResponseDto();
                            // AppRoute.offAll(page: const LoginScreen());
                            AppRoute.back();
                            Get.put(HomeController()).setBottomNavIndex = 0;
                          },
                          cancel: () {},
                          title: "Are you want to logout?",
                        );
                      },
                      icon: const Icon(
                        Icons.logout,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Log Out",
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _customListTile({
    required Icon icon,
    required String title,
    required Color color,
    GestureTapCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.grey100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const SizedBox(
              width: 20,
            ),
            icon,
            const SizedBox(
              width: 20,
            ),
            CustomText.heading12600(
              text: title,
              color: color,
            ),
          ],
        ),
      ),
    );
  }

  profilePicBanner() async {
    Rx<File?> image = Rx<File?>(null);
    XFile? pickedFile;
    RxBool isImageSelected = false.obs;
    RxBool isButtonDisabled = false.obs;

    if (profileController.profilePicture.value != null) {
      image.value = profileController.profilePicture.value;
    }
    Get.defaultDialog(
      title: "Profile Picture",
      titleStyle: const TextStyle(
        fontSize: 0,
      ),
      contentPadding: const EdgeInsets.all(0),
      titlePadding: const EdgeInsets.all(0),
      backgroundColor: AppColors.white,
      radius: 12,
      content: Container(
        height: 364,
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
        child: Obx(
          () => Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText.heading16700(
                text: "Profile Picture",
                color: AppColors.black,
              ),
              Container(
                height: 200.0.obs.value,
                width: 200,
                decoration: BoxDecoration(
                  color: AppColors.grey300,
                  borderRadius: BorderRadius.circular(200),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(200),
                  child: (image.value != null)
                      ? Image.file(
                          image.value!,
                          errorBuilder: (context, error, stackTrace) {
                            return const CircularProgressIndicator(
                              color: AppColors.primary,
                            );
                          },
                        )
                      : const Icon(
                          Icons.person,
                          size: 100,
                          color: AppColors.grey600,
                        ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      fixedSize: const Size(100, 30),
                    ),
                    onPressed: () async {
                      // image.value = File("");
                      // pickedFile = await picker.pickImage(source: ImageSource.gallery);
                      // File? resizedFile = await profileImageController.resizeFile(pickedFile: pickedFile);
                      // if (resizedFile != null) {
                      //   image.value = File(resizedFile.path);
                      //   log("$image");
                      //   isImageSelected.value = true;
                      // } else {
                      //   if (profileImageController.profilePicture.value != null) {
                      //     image.value = profileImageController.profilePicture.value;
                      //   }
                      // }
                      image.value = File("");
                      pickedFile = await CustomImagePicker.pickImage();
                      if (pickedFile != null) {
                        image.value = File(pickedFile!.path);
                        isImageSelected.value = true;
                      } else if (profileController.profilePicture.value != null) {
                        image.value = profileController.profilePicture.value;
                      }
                    },
                    child: CustomText.heading12600(text: "Change"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (!isButtonDisabled.value && isImageSelected.value) {
                        isButtonDisabled.value = true;
                        // await profileController.updateProfilePic(
                        //   file: image.value!,
                        // );
                        // await profileController.getProfilePic();
                        isButtonDisabled.value = false;
                        Get.back();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: (isImageSelected.value) ? AppColors.primary : AppColors.grey300,
                      fixedSize: const Size(100, 30),
                    ),
                    child: (isButtonDisabled.value)
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.white,
                            ),
                          )
                        : CustomText.heading12600(text: "Save"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
