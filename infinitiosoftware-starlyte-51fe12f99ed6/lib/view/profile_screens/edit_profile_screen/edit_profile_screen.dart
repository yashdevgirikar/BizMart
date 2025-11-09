import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view_model/profile/profile_controller.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  RxBool isLoading = false.obs;
  ProfileController profileController = Get.put(ProfileController());
  FocusNode firstNameFocus = FocusNode();
  FocusNode lastNameFocus = FocusNode();
  FocusNode mobileNoFocus = FocusNode();
  FocusNode emailFocus = FocusNode();
  @override
  void initState() {
    super.initState();
    // profileController.updateFields();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Edit Profile",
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
                    CustomText.heading12600(
                      text: "Edit First Name",
                      color: AppColors.black,
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    AppTextfield(
                      controller: profileController.firstNameController,
                      hint: "first name",
                      focusNode: firstNameFocus,
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, firstNameFocus, lastNameFocus);
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomText.heading12600(
                      text: "Edit Last Name",
                      color: AppColors.black,
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    AppTextfield(
                      controller: profileController.lastNameController,
                      hint: "last name",
                      focusNode: lastNameFocus,
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, lastNameFocus, mobileNoFocus);
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomText.heading12600(
                      text: "Edit Mobile No.",
                      color: AppColors.black,
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    AppTextfield(
                      controller: profileController.mobileNoController,
                      hint: "mobile no.",
                      focusNode: mobileNoFocus,
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, mobileNoFocus, emailFocus);
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomText.heading12600(
                      text: "Edit Email Id",
                      color: AppColors.black,
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    AppTextfield(
                      controller: profileController.emailIdController,
                      hint: "email id",
                      focusNode: emailFocus,
                      onFieldSubmitted: (value) {
                        emailFocus.unfocus();
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            AppButton(
              width: width - 40,
              onPressed: () async {
                isLoading.value = true;
                await Future.delayed(const Duration(seconds: 2));
                // await profileController.updateUser().then((success) {
                //   if (success) {
                //     Get.back();
                //     Utils.toastMassage("Profile Updated");
                //   }
                // }).catchError((error) {});
                isLoading.value = false;
              },
              title: Obx(
                () => (isLoading.value)
                    ? Utils.loader(color: AppColors.white)
                    : CustomText.heading12600(
                        text: "Save Changes",
                      ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
