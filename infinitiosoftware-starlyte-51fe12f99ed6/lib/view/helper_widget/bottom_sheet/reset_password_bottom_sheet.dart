import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class ResetPasswordBottomSheet {
  static void resetPasswordBottomSheet(BuildContext context) async {
    double width = MediaQuery.of(context).size.width;
    TextEditingController newPassword = TextEditingController();
    TextEditingController renewPassword = TextEditingController();
    final formKey = GlobalKey<FormState>();

    Get.bottomSheet(
      enableDrag: true,
      backgroundColor: AppColors.white,
      isScrollControlled: true,
      Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          width: width,
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            color: AppColors.white,
          ),
          child: Form(
            key: formKey,
            child: ListView(
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              children: [
                const SizedBox(
                  height: 10,
                ),
                Container(
                  height: 4,
                  width: 40,
                  margin: EdgeInsets.symmetric(
                    horizontal: (width / 2) - 40,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: AppColors.grey300,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.all(5),
                  child: Row(
                    children: [
                      CustomText.heading16700(
                        text: "Change Password",
                        color: AppColors.black,
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: const SizedBox(
                          height: 20,
                          width: 20,
                          child: Icon(Icons.close),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                AppTextfield(
                  controller: newPassword,
                  hint: "Enter New Password",
                  validator: (text) {
                    RegExp passwordPattern = RegExp(
                      r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&#])[A-Za-z\d@$!%*?&#]{8,}$',
                    );
                    if (newPassword.text.trim().contains(passwordPattern)) {
                      return null;
                    } else {
                      return "Password Constraind Not Match";
                    }
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                AppTextfield(
                  controller: renewPassword,
                  hint: "Re-Enter Password",
                  validator: (text) {
                    if (newPassword.text.trim() != renewPassword.text.trim()) {
                      return "Password Not Match";
                    } else {
                      return null;
                    }
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                AppButton(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;
                  },
                  title: CustomText.heading12600(text: "Change Password"),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
