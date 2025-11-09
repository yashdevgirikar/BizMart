import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/address/address_dto.dart';
import 'package:starlyte/model/order/order_dto.dart';
import 'package:starlyte/model/order/order_item_dto.dart';
import 'package:starlyte/model/order/order_response_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/address/address_banner.dart';
import 'package:starlyte/view/helper_widget/app_confirm_diallog/app_confirm_diallog.dart';
import 'package:starlyte/view/helper_widget/app_images/app_memory_image.dart';
import 'package:starlyte/view/helper_widget/dashed_divider/dashed_divider.dart';
import 'package:starlyte/view/helper_widget/order/order_status.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class OrderDetailsBanner extends StatefulWidget {
  final OrderDto orderDto;
  final String status;
  const OrderDetailsBanner({super.key, required this.orderDto, required this.status});

  @override
  State<OrderDetailsBanner> createState() => _OrderDetailsBannerState();
}

class _OrderDetailsBannerState extends State<OrderDetailsBanner> {
  late Future<OrderResponseDto?> productDetails;
  OrderController orderController = Get.put(OrderController());

  @override
  void initState() {
    super.initState();
    productDetails = orderController.getOrderById(orderId: widget.orderDto.orderId);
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
            child: FutureBuilder(
              future: productDetails,
              builder: (context, snapshot) {
                final bool result = snapshot.connectionState == ConnectionState.done;
                return Skeletonizer(
                  enabled: !(result),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (snapshot.data?.orderDto?.items != null)
                        ...snapshot.data!.orderDto!.items!.map(
                          (e) => _orderPrducts(width: width, item: e),
                        ),
                      const SizedBox(
                        height: 5,
                      ),
                      _billBanner(title: "Sub Amount:", amount: "${Utils.formatPrice(snapshot.data?.orderDto?.subAmount.toString())}"),
                      // _billBanner(title: "Tax:", amount: "900"),
                      _billBanner(title: "Delivery Charge:", amount: "${Utils.formatPrice(snapshot.data?.orderDto?.deliveryCharges.toString())}"),
                      _totalBillBanner(title: "Total Amount:", amount: "${Utils.formatPrice(snapshot.data?.orderDto?.totalAmount.toString())}"),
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
                            Flexible(
                              child: AddressBanner(
                                isCheckOut: false,
                                addressDto: widget.orderDto.addressDto ?? AddressDto(),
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
        },
      ),
    );
  }

  _orderPrducts({
    required double width,
    required OrderItemDto item,
  }) {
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
                                    data: (item.productDto?.imageDtoList != null && item.productDto!.imageDtoList!.isNotEmpty) ? item.productDto!.imageDtoList!.first.fileData ?? Uint8List(0) : Uint8List(0),
                                    // file: item.productDto?.imageDtoList?.first.fileData ?? File("path"),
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
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText.body10500(
                                      text: item.productDto?.name ?? "",
                                      color: AppColors.black,
                                    ),
                                    CustomText.heading12600(
                                      text: item.productModelName ?? "",
                                      color: AppColors.black,
                                    ),
                                    CustomText.body10500(
                                      text: "Quantity: ${item.quantity ?? 0}",
                                      color: AppColors.black,
                                    ),
                                    CustomText.body10500(
                                      text: "Amount: ${Utils.formatPrice(((item.quantity ?? 0) * (item.productDto?.sellingPrice ?? 0.0)).toString())}",
                                      color: AppColors.black,
                                    ),
                                  ],
                                ),
                              ),
                              if (widget.status == OrderStatus.received)
                                IconButton(
                                  onPressed: () async {
                                    if ((await productDetails)?.orderDto?.items != null && ((await productDetails)!.orderDto!.items!.length <= 1)) {
                                      Utils.toastMassage("only one item remains");
                                      return;
                                    }
                                    AppConfirmDiallog.showAppConfirmDiallog(
                                      context,
                                      ok: () async {
                                        await orderController
                                            .deleteOrderItem(
                                          orderItemId: item.orderItemId ?? "",
                                        )
                                            .then(
                                          (value) async {
                                            if (true) {
                                              setState(() {
                                                productDetails = orderController.getOrderById(orderId: widget.orderDto.orderId);
                                                Get.back();
                                              });
                                            }
                                          },
                                        ).onError(
                                          (error, stackTrace) {},
                                        );
                                      },
                                      cancel: () {},
                                      title: "want to delete?",
                                    );
                                  },
                                  icon: Icon(
                                    Icons.delete_outline,
                                    size: 20,
                                    color: AppColors.error,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // const SizedBox(
              //   height: 5,
              // ),
              // const Divider(
              //   height: 1,
              // ),
              // const SizedBox(
              //   height: 5,
              // ),
              // if (item.cartModelDtoList != null)
              //   ...item.cartModelDtoList!.map(
              //     (e) => Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         CustomText.body10500(
              //           text: e.productModelName ?? "",
              //           color: AppColors.black,
              //         ),
              //         CustomText.body10500(
              //           text: "${e.quantity ?? 0}",
              //           color: AppColors.black,
              //         ),
              //       ],
              //     ),
              //   ),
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
