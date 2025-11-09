import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_date_picker/app_date_picker.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

class ForgotPasswordBottomSheet {
  static void forgotPasswordByEmailBottomSheet(BuildContext context) async {
    double width = MediaQuery.of(context).size.width;
    TextEditingController emailController = TextEditingController();
    AuthController authController = Get.put(AuthController());
    final formKey = GlobalKey<FormState>();
    RxBool isLoading = false.obs;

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
                        text: "Forgot Password",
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
                  controller: emailController,
                  hint: "Enter Email ID",
                  validator: (text) {
                    if (text != null && text.isEmail) {
                      return null;
                    } else if (text != null && text.trim().isNotEmpty) {
                      return "Please Enter Valid Email";
                    } else {
                      return "Please Enter Email";
                    }
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                AppButton(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;
                    if (isLoading.value) return;
                    isLoading.value = true;
                    await authController
                        .forgetPasswordByEmail(
                      email: emailController.text.trim(),
                    )
                        .then((value) {
                      if (value) {
                        AppRoute.back();
                        Utils.toastMassage("Reset password link sent");
                      }
                    }).onError((error, stackTrace) {});
                    isLoading.value = false;
                  },
                  title: Obx(
                    () => (isLoading.value) ? Utils.loader(color: AppColors.white) : CustomText.heading12600(text: "Send Email"),
                  ),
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

  static void forgotPasswordBottomSheet(BuildContext context) async {
    double width = MediaQuery.of(context).size.width;
    DateTime? date;
    TextEditingController usernameController = TextEditingController();
    TextEditingController dobController = TextEditingController();
    TextEditingController newPassword = TextEditingController();
    TextEditingController renewPassword = TextEditingController();
    AuthController authController = Get.put(AuthController());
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
                        text: "Forgot Password",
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
                  controller: usernameController,
                  hint: "Enter mobile no.",
                  validator: (text) {
                    if (newPassword.text.trim().isNotEmpty) {
                      return null;
                    } else {
                      return "Please Enter mobile no.";
                    }
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                AppTextfield(
                  controller: dobController,
                  hint: "Enter DOB",
                  readOnly: true,
                  suffixIcon: const Icon(
                    Icons.calendar_today_outlined,
                    size: 20,
                  ),
                  onTap: () async {
                    date = await AppDatePicker.datePicker(
                      context: context,
                      startDate: DateTime(1900),
                      initialDate: DateTime.now(),
                      lastDate: DateTime.now(),
                    );
                    if (date == null) return;
                    DateFormat dateFormat = DateFormat("dd MMM yyyy");
                    dobController.text = dateFormat.format(date!);
                  },
                  validator: (text) {
                    if (dobController.text.trim().isNotEmpty) {
                      return null;
                    } else {
                      return "Please Enter DOB";
                    }
                  },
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
                    if (date == null) return;
                    await authController
                        .forgetPassword(
                      mobileNo: usernameController.text.trim(),
                      newPassword: newPassword.text.trim(),
                      dob: date!,
                    )
                        .then((value) {
                      if (value) {
                        Utils.toastMassage("Password updated");
                      }
                    }).onError((error, stackTrace) {});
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
