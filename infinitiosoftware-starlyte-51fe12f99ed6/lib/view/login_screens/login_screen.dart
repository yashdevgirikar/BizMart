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
import 'package:starlyte/view/helper_widget/bottom_sheet/forgot_password_bottom_sheet.dart';
import 'package:starlyte/view/login_screens/signup_screen.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  AuthController authController = Get.put(AuthController());
  RxBool isLoading = false.obs;

  final FocusNode userNameFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    userNameController.dispose();
    passwordController.dispose();
    userNameFocus.dispose();
    passwordFocus.dispose();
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
            const BackgroundScreen(stops: [00, 0.5]),
            Positioned(
              top: 0,
              child: SizedBox(
                height: height * .40,
                width: width,
                child: const BackgroundScreen(stops: [00, 0.5]),
              ),
            ),
            // Positioned(
            //   top: 50,
            //   child: SvgPicture.asset(
            //     Assets.timeloomLogo,
            //     height: 250, //height * .3,
            //     width: 250, //width * .3,
            //   ),
            // ),
            Positioned(
              top: 50,
              child: Image.asset(
                AppAssets.appLogo,
                //fit: BoxFit.cover,
                height: 200,
                width: 200,
              ),
            ),
            Container(
              height: height * .66,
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                  ),
                  physics: const ScrollPhysics(),
                  children: [
                    const Center(
                      child: AppText(
                        text: "Welcome",
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const Center(
                      child: AppText(
                        text: "Enter your email id and password to login.",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    AppTextfield(
                        focusNode: userNameFocus,
                        controller: userNameController,
                        hint: "Your Email ID",
                        onFieldSubmitted: (value) {
                          Utils.fieldFocusChange(
                            context,
                            userNameFocus,
                            passwordFocus,
                          );
                        },
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please Enter valid Email";
                          } else {
                            return null;
                          }
                        }),
                    const SizedBox(
                      height: 20,
                    ),
                    AppTextfield(
                      focusNode: passwordFocus,
                      controller: passwordController,
                      hint: "Your Password",
                      isPassword: true,
                      onFieldSubmitted: (value) {
                        passwordFocus.unfocus();
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please Enter valid Password";
                        } else {
                          return null;
                        }
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 7,
                      ),
                      child: Row(
                        children: [
                          const Spacer(),
                          GestureDetector(
                            onTap: () {
                              ForgotPasswordBottomSheet.forgotPasswordByEmailBottomSheet(context);
                            },
                            child: const SizedBox(
                              child: AppText(
                                text: "Forgot Password?",
                                fontSize: 12,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                                textAlign: TextAlign.end,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ),
                        ],
                      ),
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
                            .login(
                          username: userNameController.text.trim(),
                          password: passwordController.text.trim(),
                        )
                            .then((value) {
                          if (value) {
                            if (value) {
                              Utils.toastMassage("Login Success");
                              // AppRoute.to(page: const HomeScreen());
                              AppRoute.back();
                            }
                          } else {
                            Utils.toastMassage("Login Failed");
                          }
                        }).catchError((error) {});
                        isLoading.value = false;
                      },
                      title: Obx(
                        () => (isLoading.value)
                            ? Utils.loader(color: AppColors.white)
                            : CustomText.heading12600(
                                text: "Log In",
                              ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          AppRoute.to(page: const SignUpScreen());
                        },
                        child: const Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "Don't Have Account? ",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black,
                                  height: 16.94 / 14,
                                ),
                              ),
                              TextSpan(
                                text: "Sign Up",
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
