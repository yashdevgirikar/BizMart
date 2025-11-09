import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/order/order_item_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/dashed_divider/dashed_divider.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class OrderBanner extends StatefulWidget {
  final int index;
  final String status;
  const OrderBanner({
    super.key,
    required this.index,
    required this.status,
  });

  @override
  State<OrderBanner> createState() => _OrderBannerState();
}

class _OrderBannerState extends State<OrderBanner> {
  OrderController orderController = Get.put(OrderController());

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: orderController.getUserOrders,
      builder: (context, snapshot) {
        if (!(snapshot.connectionState == ConnectionState.done)) {
          return SizedBox();
        }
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
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(
                          width: 15,
                        ),
                        CustomText.heading12600(
                          text: "Order Id: ${snapshot.data?.orderDtoList?[widget.index].orderId != null && snapshot.data!.orderDtoList![widget.index].orderId!.length > 5 ? snapshot.data?.orderDtoList![widget.index].orderId!.substring(0, 4) : snapshot.data?.orderDtoList?[widget.index].orderId}",
                          color: AppColors.black,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Divider(
                      height: 1,
                      color: AppColors.grey900,
                    ),
                    if (snapshot.data?.orderDtoList?[widget.index].items != null)
                      ...snapshot.data!.orderDtoList![widget.index].items!.map(
                        (e) => _orderPrducts(width: width, item: e),
                      ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomText.heading12600(
                          text: "Total Amount: ${snapshot.data?.orderDtoList?[widget.index].totalAmount}",
                          color: AppColors.black,
                        ),
                        const SizedBox(
                          width: 15,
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
      },
    );
  }

  _orderPrducts({
    required double width,
    required OrderItemDto item,
  }) {
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.all(0),
      physics: const ScrollPhysics(),
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          // decoration: BoxDecoration(
          //   color: AppColors.grey200,
          //   borderRadius: BorderRadius.circular(12),
          //   border: Border.all(
          //     color: AppColors.grey300,
          //   ),
          // ),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: CustomText.heading12600(
                                  text: item.productDto?.name ?? "",
                                  color: AppColors.black,
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              CustomText.heading12500(
                                text: "Amount: ${Utils.formatPrice(((item.quantity ?? 0) * (item.productDto?.sellingPrice ?? 0.0)).toString())}",
                                color: AppColors.black,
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText.body10500(
                    text: item.productModelName ?? "",
                    color: AppColors.black,
                  ),
                  CustomText.body10500(
                    text: "${item.quantity ?? 0}",
                    color: AppColors.black,
                  ),
                ],
              ),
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
}
