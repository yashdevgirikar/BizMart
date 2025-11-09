import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/model/cart/cart_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/check_out/check_out_banner.dart';
import 'package:starlyte/view/home_screen/home_screen.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class CheckOutScreen extends StatefulWidget {
  final List<CartDto> cartItems;
  const CheckOutScreen({super.key, required this.cartItems});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  RxBool isLoading = false.obs;
  OrderController orderController = Get.put(OrderController());
  AuthController authController = Get.put(AuthController());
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
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    CheckOutBanner(
                      cartItems: widget.cartItems,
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
                if (orderController.selectedAddress.value == null) {
                  Utils.toastMassage("Please select address");
                  return;
                }
                isLoading.value = true;
                await orderController
                    .createOrder(
                  userId: authController.loginResponseDto.userDto?.userId ?? "",
                  addressId: orderController.selectedAddress.value?.id ?? "",
                  sellerId: widget.cartItems.first.productDto?.sellerId ?? "",
                  cartIds: widget.cartItems.map((e) => e.cartId ?? "").toList(),
                )
                    .then((value) {
                  if (value) {
                    Utils.toastMassage("Order Placed");
                    AppRoute.offAll(page: const HomeScreen());
                  }
                }).onError((error, stackTrace) {});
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
