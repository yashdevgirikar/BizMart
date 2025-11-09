import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/check_out/check_out_banner.dart';

class OrderConfirmScreen extends StatefulWidget {
  const OrderConfirmScreen({super.key});

  @override
  State<OrderConfirmScreen> createState() => _OrderConfirmScreenState();
}

class _OrderConfirmScreenState extends State<OrderConfirmScreen> {
  RxBool isLoading = false.obs;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Check Out",
              onTap: () {},
            ),
            const Divider(height: 1),
            Expanded(
              child: Container(
                //height: height * .84,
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
                  children: const [
                    SizedBox(
                      height: 10,
                    ),
                    CheckOutBanner(cartItems: [],),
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
                isLoading.value = false;
              },
              title: Obx(
                () => (isLoading.value)
                    ? Utils.loader(color: AppColors.white)
                    : CustomText.heading12600(
                        text: "Confirm",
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
