import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/check_out/check_out_screen/check_out_screen.dart';
import 'package:starlyte/view/helper_widget/product/cart_product_listview.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/cart/cart_controller.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  CartController cartController = Get.put(CartController());
  AuthController authController = Get.put(AuthController());
  @override
  void initState() {
    super.initState();
    cartController.getCart(userId: authController.loginResponseDto.userDto?.userId ?? "");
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
              title: "Cart",
              onTap: () {},
              isBackButton: false,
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
                    // if (cartController.cartDtoList.isEmpty)
                    //   SizedBox(
                    //     child: Center(
                    //       child: CustomText.heading12500(
                    //         text: "Cart is empty",
                    //         color: AppColors.black,
                    //       ),
                    //     ),
                    //   ),
                    CartProductListview(),
                    const SizedBox(
                      height: 10,
                    ),
                    AppButton(
                      title: CustomText.heading12600(
                        text: "Buy now",
                      ),
                      onPressed: () {
                        double totalAmount = 0;
                        if (cartController.cartDtoList.isEmpty) return;
                        final ids = cartController.cartDtoList.map(
                          (a) {
                            totalAmount = totalAmount + ((a.totalQuantity ?? 0) * (a.productDto?.sellingPrice ?? 0));
                            return a.productDto?.sellerId ?? "";
                          },
                        ).toList();
                        if (ids.toSet().length != 1) {
                          Utils.toastMassage('Select unique seller');
                          return;
                        }
                        if (totalAmount < 5000) {
                          Utils.toastMassage('minimum order amount: 5000');
                          return;
                        }
                        AppRoute.to(
                            page: CheckOutScreen(
                          cartItems: cartController.cartDtoList,
                        ));
                      },
                    ),
                    const SizedBox(
                      height: 10,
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
