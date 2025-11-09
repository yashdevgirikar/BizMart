import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:number_paginator/number_paginator.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_loading/app_loading.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/order/order_status.dart';
import 'package:starlyte/view/helper_widget/order/seller_order/seller_order_banner.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class SellerOrderListview extends StatefulWidget {
  // final List<OrderDto> orderList;
  final String status;
  const SellerOrderListview({
    super.key,
    // required this.orderList,
    required this.status,
  });

  @override
  State<SellerOrderListview> createState() => _SellerOrderListviewState();
}

class _SellerOrderListviewState extends State<SellerOrderListview> {
  OrderController orderController = Get.put(OrderController());
  AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    orderController.getSellerOrders = orderController.getOrderBySeller(
      userId: authController.loginResponseDto.userDto!.userId ?? "",
      orderStatus: OrderStatus.orderStatusMap[widget.status]!.name,
      page: 0,
      size: 10,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: orderController.getSellerOrders,
      builder: (context, snapshot) {
        final bool result = snapshot.connectionState == ConnectionState.done;
        if (result && snapshot.data?.orderDtoList != null && snapshot.data!.orderDtoList!.isNotEmpty)
          return ListView(
            shrinkWrap: true,
            physics: const ScrollPhysics(),
            padding: const EdgeInsets.only(),
            children: [
              ListView.builder(
                shrinkWrap: true,
                physics: const ScrollPhysics(),
                padding: const EdgeInsets.only(top: 10),
                itemCount: snapshot.data?.orderDtoList?.length ?? 0,
                itemBuilder: (context, index) {
                  return SellerOrderBanner(
                    index: index,
                    status: widget.status,
                  );
                },
              ),
              SizedBox(
                height: 10,
              ),
              if (snapshot.data?.totalPages != null && snapshot.data!.totalPages! >= 2)
                Skeletonizer(
                  enabled: !result,
                  child: NumberPaginator(
                    initialPage: snapshot.data?.number ?? 0,
                    numberPages: snapshot.data!.totalPages ?? 1,
                    onPageChange: (pageNo) async {
                      orderController.getSellerOrders = orderController.getOrderBySeller(
                        userId: authController.loginResponseDto.userDto!.userId ?? "",
                        orderStatus: OrderStatus.orderStatusMap[widget.status]!.name,
                        page: pageNo,
                      );
                      setState(() {});
                    },
                  ),
                ),
            ],
          );
        else if (snapshot.connectionState == ConnectionState.waiting) {
          return AppLoading.showLoadingWidget(context);
        }
        return SizedBox(
          child: Center(
            child: CustomText.heading12500(
              text: "Order not found",
              color: AppColors.black,
            ),
          ),
        );
      },
    );
  }
}
