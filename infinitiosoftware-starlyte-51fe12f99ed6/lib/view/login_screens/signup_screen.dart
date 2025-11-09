import 'package:intl/intl.dart';
import 'package:starlyte/helper_widget.dart/app_date_picker/app_date_picker.dart';
import 'package:starlyte/helper_widget.dart/app_dropdown/app_dropdown.dart';
import 'package:starlyte/resources/app_assets/app_assets.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_texts/app_text.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/background_screens/background_screen.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  List<String> genderList = ["MALE", "FEMALE", "OTHER", "Not Prefer to Say"];
  String? gender = "MALE";
  DateTime? date;

  AuthController authController = Get.put(AuthController());

  // TextEditingControllers
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  // FocusNodes
  final FocusNode firstNameFocus = FocusNode();
  final FocusNode lastNameFocus = FocusNode();
  final FocusNode usernameFocus = FocusNode();
  final FocusNode mobileFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();
  final FocusNode genderFocus = FocusNode();
  final FocusNode dobFocus = FocusNode();

  RxBool isLoading = false.obs;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    mobileController.dispose();
    emailController.dispose();
    passwordController.dispose();
    genderController.dispose();
    dobController.dispose();

    firstNameFocus.dispose();
    lastNameFocus.dispose();
    mobileFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    genderFocus.dispose();
    dobFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            const BackgroundScreen(stops: [0.0, 0.5]),
            Positioned(
              top: 0,
              child: SizedBox(
                height: height * .30,
                width: width,
                child: const BackgroundScreen(stops: [00, 0.5]),
              ),
            ),
            Positioned(
              top: 30,
              child: Image.asset(
                AppAssets.appLogo,
                //fit: BoxFit.cover,
                height: 150,
                width: 150,
              ),
            ),
            Container(
              height: height * .75,
              width: width,
              padding: const EdgeInsets.all(22),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
                color: AppColors.white,
              ),
              child: Form(
                key: formKey,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  physics: const ScrollPhysics(),
                  children: [
                    const Center(
                      child: AppText(
                        text: "Create Account",
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(height: 20),
                    AppTextfield(
                      focusNode: firstNameFocus,
                      controller: firstNameController,
                      hint: "First Name",
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, firstNameFocus, lastNameFocus);
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter your first name";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    AppTextfield(
                      focusNode: lastNameFocus,
                      controller: lastNameController,
                      hint: "Last Name",
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, lastNameFocus, usernameFocus);
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter your last name";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: width - 160,
                      child: AppTextfield(
                        focusNode: usernameFocus,
                        controller: usernameController,
                        hint: "username",
                        onFieldSubmitted: (value) {
                          Utils.fieldFocusChange(context, usernameFocus, mobileFocus);
                        },
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter username";
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: width - 160,
                      child: AppTextfield(
                        focusNode: mobileFocus,
                        controller: mobileController,
                        hint: "Mobile No. without (+91)",
                        onFieldSubmitted: (value) {
                          Utils.fieldFocusChange(context, mobileFocus, emailFocus);
                        },
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your mobile number";
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    AppTextfield(
                      focusNode: emailFocus,
                      controller: emailController,
                      hint: "Email",
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, emailFocus, passwordFocus);
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter your email";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    AppTextfield(
                      focusNode: passwordFocus,
                      controller: passwordController,
                      isPassword: true,
                      hint: "Password",
                      onFieldSubmitted: (value) {
                        Utils.fieldFocusChange(context, passwordFocus, genderFocus);
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter a password";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    AppTextfield(
                      focusNode: dobFocus,
                      controller: dobController,
                      hint: "Date of Birth",
                      readOnly: true,
                      suffixIcon: const Icon(
                        Icons.calendar_today_outlined,
                        size: 20,
                      ),
                      onTap: () async {
                        DateTime? dt;
                        dt = await AppDatePicker.datePicker(
                          context: context,
                          startDate: DateTime(1900),
                          initialDate: DateTime.now(),
                          lastDate: DateTime.now(),
                        );
                        if (dt == null) return;
                        date = dt;
                        DateFormat dateFormat = DateFormat("dd MMM yyyy");
                        dobController.text = dateFormat.format(dt);
                      },
                      onFieldSubmitted: (value) {
                        dobFocus.unfocus();
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please enter your date of birth";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    AppDropdown<String>(
                      items: genderList
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: CustomText.heading12500(
                                text: e,
                                color: AppColors.black,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        gender = value;
                      },
                      hint: "Select Gender",
                    ),
                    const SizedBox(height: 20),
                    AppButton(
                      onPressed: () async {
                        if (!formKey.currentState!.validate()) return;
                        if (isLoading.value) return;
                        isLoading.value = true;
                        await authController
                            .signup(
                          firstName: firstNameController.text,
                          lastName: lastNameController.text,
                          username: usernameController.text,
                          mobileNo: mobileController.text,
                          email: emailController.text,
                          password: passwordController.text,
                          gender: gender!,
                          dob: date?.toIso8601String() ?? "",
                        )
                            .then((value) {
                          if (value) {
                            AppRoute.back();
                          } else {
                            // Utils.toastMassage("Login Failed");
                          }
                        }).catchError((error) {});
                        isLoading.value = false;
                      },
                      title: Obx(
                        () => (isLoading.value)
                            ? Utils.loader(color: AppColors.white)
                            : CustomText.heading12600(
                                text: "Sign Up",
                              ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: const Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "Already have an account? ",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black,
                                  height: 16.94 / 14,
                                ),
                              ),
                              TextSpan(
                                text: "Log In",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primary,
                                  height: 16 / 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
}
