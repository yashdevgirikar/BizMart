import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/check_out/check_out_screen/check_out_screen.dart';
import 'package:starlyte/view/helper_widget/app_images/app_memory_image.dart';
import 'package:starlyte/view/helper_widget/dashed_divider/dashed_divider.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/cart/cart_controller.dart';

class CartProduct extends StatefulWidget {
  final int index;
  const CartProduct({super.key, required this.index});

  @override
  State<CartProduct> createState() => _CartProductState();
}

class _CartProductState extends State<CartProduct> {
  CartController cartController = Get.put(CartController());
  AuthController authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    double? totalPrice = cartController.cartDtoList[widget.index].productDto!.sellingPrice! * cartController.cartDtoList[widget.index].totalQuantity!;
    // File? file = widget.cartDto.productDto?.imageDto?.fileData;
    return GestureDetector(
      onTap: () {
        // AppRoute.to(
        //     page: ProductScreen(
        //   productDto: widget.productDto,
        // ));
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          double width = constraints.maxWidth;
          return Container(
            width: width,
            margin: const EdgeInsets.only(
              bottom: 10,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.grey300,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.grey100,
                        border: const Border(
                            right: BorderSide(
                          color: AppColors.grey300,
                        )),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AppMemoryImage(
                          data: cartController.cartDtoList[widget.index].productDto?.imageDto?.fileData ?? Uint8List(0),
                          // file: file ?? File("path"),
                          //width: 150,
                          //height: 180,
                          width: 100,
                          height: 100,
                          boxFit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        width: width,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText.body10500(
                              text: "",
                              color: AppColors.black,
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            CustomText.heading12600(
                              text: cartController.cartDtoList[widget.index].productDto?.name ?? "",
                              color: AppColors.black,
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            CustomText.body10500(
                              text: "Total quantity: ${cartController.cartDtoList[widget.index].totalQuantity ?? 0}",
                              color: AppColors.black,
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            CustomText.body10500(
                              text: "Total price: ${Utils.formatPrice(totalPrice.toString())}",
                              color: AppColors.black,
                            ),
                          ],
                        ),
                      ),
                    ),
                    // IconButton(
                    //   onPressed: () {},
                    //   icon: const Icon(
                    //     Icons.favorite_outline,
                    //     size: 20,
                    //   ),
                    // ),
                    // const SizedBox(
                    //   width: 10,
                    // ),
                  ],
                ),
                // const SizedBox(
                //   height: 10,
                // ),
                const Divider(
                  height: 1,
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText.heading12500(
                        text: "Model",
                        color: AppColors.black,
                      ),
                      CustomText.heading12500(
                        text: "Quantity",
                        color: AppColors.black,
                      ),
                    ],
                  ),
                ),
                const DashedDivider(
                  color: AppColors.grey400,
                ),
                ...cartController.cartDtoList[widget.index].models!.map(
                  (e) => Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText.body10500(
                          text: e.productModelName ?? "",
                          color: AppColors.black,
                        ),
                        CustomText.body10500(
                          text: "${e.quantity ?? 0}",
                          color: AppColors.black,
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(
                  height: 1,
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    const SizedBox(
                      width: 10,
                    ),
                    IconButton(
                      onPressed: () async {
                        await cartController.deleteCart(cartId: cartController.cartDtoList[widget.index].cartId ?? "").then((value) async {
                          await cartController.getCart(userId: authController.loginResponseDto.userDto?.userId ?? "");
                        }).onError((error, StackTrace) {});
                      },
                      icon: const Icon(
                        Icons.delete_outlined,
                        size: 25,
                        color: AppColors.error,
                      ),
                    ),
                    const Spacer(),
                    AppButton(
                      title: CustomText.body10500(
                        text: "Buy now",
                      ),
                      height: 40,
                      width: 80,
                      borderRadius: BorderRadius.circular(24),
                      onPressed: () {
                        if (totalPrice < 5000) {
                          Utils.toastMassage("minimum order amount: 5000");
                          return;
                        }
                        AppRoute.to(
                            page: CheckOutScreen(
                          cartItems: [cartController.cartDtoList[widget.index]],
                        ));
                      },
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
