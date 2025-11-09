
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/cart/cart_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/address_screen/address_screen.dart';
import 'package:starlyte/view/helper_widget/address/address_banner.dart';
import 'package:starlyte/view/helper_widget/app_images/app_memory_image.dart';
import 'package:starlyte/view/helper_widget/dashed_divider/dashed_divider.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

// ignore: must_be_immutable
class CheckOutBanner extends StatefulWidget {
  final List<CartDto> cartItems;
  const CheckOutBanner({super.key, required this.cartItems});

  @override
  State<CheckOutBanner> createState() => _CheckOutBannerState();
}

class _CheckOutBannerState extends State<CheckOutBanner> {
  // RxBool isAddressSelected = false.obs;
  OrderController orderController = Get.put(OrderController());
  RxDouble totalAmount = 0.0.obs;
  RxDouble deliveryCharges = 0.0.obs;
  RxDouble subAmount = 0.0.obs;

  @override
  void initState() {
    super.initState();
    _calculateAmount();
  }

  _calculateAmount() {
    subAmount.value = 0;
    totalAmount.value = 0;
    deliveryCharges.value = 0;

    for (var i in widget.cartItems) {
      if (i.totalQuantity != null && i.productDto != null) {
        subAmount.value += i.totalQuantity! * i.productDto!.sellingPrice!;
      }
    }
    totalAmount.value = subAmount.value + deliveryCharges.value;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // AppRoute.to(page: const ProductScreen());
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
              color: AppColors.grey100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.grey900,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...widget.cartItems.map(
                  (e) => _orderPrducts(
                    width: width,
                    cart: e,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                _billBanner(title: "Sub Amount:", amount: subAmount.value.toString()),
                // _billBanner(title: "Tax:", amount: "900"),
                _billBanner(title: "Delivery Charge:", amount: "applied later"), // deliveryCharges.value.toString()),
                _totalBillBanner(title: "Total Amount:", amount: totalAmount.value.toString()),
                const SizedBox(
                  height: 5,
                ),
                const Divider(
                  height: 1,
                  color: AppColors.grey900,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: Row(
                    children: [
                      CustomText.heading12600(
                        text: "Delivery Address",
                        color: AppColors.black,
                      ),
                      const Spacer(),
                      Obx(
                        () => (orderController.selectedAddress.value != null)
                            ? GestureDetector(
                                onTap: () {
                                  AppRoute.to(
                                      page: const AddressScreen(
                                    isCheckOut: true,
                                  ));
                                  // isAddressSelected.value = true;
                                },
                                child: CustomText.body10500(
                                  text: "Change",
                                  color: AppColors.info,
                                ),
                              )
                            : const SizedBox(),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Obx(
                        () => (orderController.selectedAddress.value != null)
                            ? Flexible(
                                child: AddressBanner(
                                  isCheckOut: false,
                                  addressDto: orderController.selectedAddress.value!,
                                ),
                              )
                            : GestureDetector(
                                onTap: () {
                                  AppRoute.to(
                                      page: const AddressScreen(
                                    isCheckOut: true,
                                  ));
                                },
                                child: Container(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: CustomText.body10500(
                                    text: "Select",
                                    color: AppColors.info,
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  _orderPrducts({
    required double width,
    required CartDto cart,
  }) {
    double totalAmount = 0;
    if (cart.totalQuantity != null && cart.productDto != null) {
      if (cart.productDto!.sellingPrice != null) {
        totalAmount = cart.productDto!.sellingPrice! * cart.totalQuantity!;
      }
    }
    return ListView(
      padding: const EdgeInsets.all(0),
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      width: width,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: AppColors.grey100,
                                  border: Border.all(
                                    color: AppColors.grey300,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: AppMemoryImage(
                                    data: cart.productDto?.imageDto?.fileData ?? Uint8List(0),
                                    // file: cart.productDto?.imageDto?.fileData ?? File("path"),
                                    //width: 150,
                                    //height: 180,
                                    width: 60,
                                    height: 60,
                                    boxFit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // CustomText.body10500(
                                  //   text: "",
                                  //   color: AppColors.black,
                                  // ),
                                  CustomText.heading12600(
                                    text: cart.productDto?.name ?? "",
                                    color: AppColors.black,
                                  ),
                                  CustomText.body10500(
                                    text: "Total Quantity: ${cart.totalQuantity ?? 0}",
                                    color: AppColors.black,
                                  ),
                                  CustomText.body10500(
                                    text: "Total Amount: ${Utils.formatPrice(totalAmount.toString())}",
                                    color: AppColors.black,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              const Divider(
                height: 1,
              ),
              const SizedBox(
                height: 5,
              ),
              if (cart.models != null && cart.models!.isNotEmpty)
                ...cart.models!.map(
                  (e) => Row(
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
            ],
          ),
        ),
        const DashedDivider(
          color: AppColors.grey400,
        ),
      ],
    );
  }

  _billBanner({
    required String title,
    required String amount,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 1,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        // vertical: 5,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText.body10500(
            text: title,
            color: AppColors.black,
          ),
          CustomText.body10500(
            text: amount,
            color: AppColors.black,
          ),
        ],
      ),
    );
  }

  _totalBillBanner({
    required String title,
    required String amount,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 1,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        // vertical: 5,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText.heading12600(
            text: title,
            color: AppColors.black,
          ),
          CustomText.heading12600(
            text: amount,
            color: AppColors.black,
          ),
        ],
      ),
    );
  }
}
