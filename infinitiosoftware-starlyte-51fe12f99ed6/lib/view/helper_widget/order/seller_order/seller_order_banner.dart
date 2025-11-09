import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/order/order_dto.dart';
import 'package:starlyte/model/order/order_item_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/app_confirm_diallog/app_confirm_diallog.dart';
import 'package:starlyte/view/helper_widget/bottom_sheet/create_order_bottom_sheet.dart';
import 'package:starlyte/view/helper_widget/dashed_divider/dashed_divider.dart';
import 'package:starlyte/view/helper_widget/order/order_status.dart';
import 'package:starlyte/view/seller_screens/order_details_screen/order_details_screen.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class SellerOrderBanner extends StatefulWidget {
  final int index;
  final String status;
  const SellerOrderBanner({
    super.key,
    required this.index,
    required this.status,
  });

  @override
  State<SellerOrderBanner> createState() => _SellerOrderBannerState();
}

class _SellerOrderBannerState extends State<SellerOrderBanner> {
  OrderController orderController = Get.put(OrderController());

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: orderController.getSellerOrders,
        builder: (context, snapshot) {
          if (!(snapshot.connectionState == ConnectionState.done)) {
            return SizedBox();
          }
          return GestureDetector(
            onTap: () {
              if (snapshot.data?.orderDtoList != null && snapshot.data!.orderDtoList!.isNotEmpty) {
                AppRoute.to(
                  page: OrderDetailsScreen(
                    orderDto: snapshot.data!.orderDtoList![widget.index],
                    status: widget.status,
                  ),
                );
              }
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
                            text: "Order Id: ${snapshot.data!.orderDtoList![widget.index].orderId != null && snapshot.data!.orderDtoList![widget.index].orderId!.length > 5 ? snapshot.data!.orderDtoList![widget.index].orderId!.substring(0, 4) : snapshot.data!.orderDtoList![widget.index].orderId}",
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
                      if (snapshot.data!.orderDtoList![widget.index].items != null)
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
                            text: "Total Amount: ${snapshot.data!.orderDtoList![widget.index].totalAmount}",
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
                      const Divider(
                        height: 1,
                        color: AppColors.grey900,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: getActions(status: widget.status, context: context, orderDto: snapshot.data!.orderDtoList![widget.index]),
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
        });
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

  List<Widget> getActions({required String status, required OrderDto orderDto, required BuildContext context}) {
    switch (status) {
      case OrderStatus.received:
        {
          return [
            AppButton(
              onPressed: () {
                AppConfirmDiallog.showAppConfirmDiallog(
                  context,
                  ok: () async {
                    await orderController
                        .changeOrderStatus(
                      orderId: orderDto.orderId ?? "",
                      status: OrderStatus.orderStatusMap[OrderStatus.cancelled]!.name,
                    )
                        .then(
                      (value) {
                        if (value) {
                          Utils.toastMassage("Canceled");
                          AppRoute.back();
                          AppRoute.back();
                        }
                      },
                    );
                  },
                  cancel: () {},
                  title: "Mark as Reject",
                );
              },
              title: CustomText.body10500(text: 'Reject'),
              color: AppColors.error,
              height: 40,
              width: 80,
              borderRadius: BorderRadius.circular(24),
            ),
            const SizedBox(
              width: 15,
            ),
            AppButton(
              onPressed: () {
                AppConfirmDiallog.showAppConfirmDiallog(
                  context,
                  ok: () async {
                    await orderController
                        .changeOrderStatus(
                      orderId: orderDto.orderId ?? "",
                      status: OrderStatus.orderStatusMap[OrderStatus.confirmed]!.name,
                    )
                        .then(
                      (value) {
                        if (value) {
                          Utils.toastMassage("Confirmed");
                          AppRoute.back();
                          AppRoute.back();
                        }
                      },
                    );
                  },
                  cancel: () {},
                  title: "Mark as Accept",
                );
              },
              title: CustomText.body10500(text: 'Accept'),
              color: AppColors.primary,
              height: 40,
              width: 80,
              borderRadius: BorderRadius.circular(24),
            ),
            const SizedBox(
              width: 15,
            ),
          ];
        }
      case OrderStatus.confirmed:
        {
          return [
            AppButton(
              onPressed: () {
                AppConfirmDiallog.showAppConfirmDiallog(
                  context,
                  ok: () async {
                    await orderController
                        .changeOrderStatus(
                      orderId: orderDto.orderId ?? "",
                      status: OrderStatus.orderStatusMap[OrderStatus.packed]!.name,
                    )
                        .then(
                      (value) {
                        if (value) {
                          Utils.toastMassage("Shiped");
                          AppRoute.back();
                          AppRoute.back();
                        }
                      },
                    );
                  },
                  cancel: () {},
                  title: "Mark as Packed",
                );
              },
              title: CustomText.body10500(text: 'Packed'),
              color: AppColors.primary,
              height: 40,
              width: 80,
              borderRadius: BorderRadius.circular(24),
            ),
            const SizedBox(
              width: 15,
            ),
          ];
        }
      case OrderStatus.packed:
        {
          return [
            AppButton(
              onPressed: () {
                CreateOrderBottomSheet.createOrderBottomSheet(context: context, isCreate: (true.obs), orderDto: orderDto);
              },
              title: CustomText.body10500(text: 'Ship'),
              color: AppColors.primary,
              height: 40,
              width: 80,
              borderRadius: BorderRadius.circular(24),
            ),
            const SizedBox(
              width: 15,
            ),
          ];
        }
      // case OrderStatus.shipped:
      //   {
      //     return [
      //       AppButton(
      //         onPressed: () {},
      //         title: CustomText.body10500(text: 'Label'),
      //         color: AppColors.primary,
      //         height: 40,
      //         width: 80,
      //         borderRadius: BorderRadius.circular(24),
      //       ),
      //       const SizedBox(
      //         width: 15,
      //       ),
      //       AppButton(
      //         onPressed: () {},
      //         title: CustomText.body10500(text: 'Manifest'),
      //         color: AppColors.primary,
      //         height: 40,
      //         width: 80,
      //         borderRadius: BorderRadius.circular(24),
      //       ),
      //       const SizedBox(
      //         width: 15,
      //       ),
      //     ];
      //   }
      default:
        {
          return [];
        }
    }
  }
}
