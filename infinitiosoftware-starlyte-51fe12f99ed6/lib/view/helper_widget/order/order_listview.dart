import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:number_paginator/number_paginator.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_loading/app_loading.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/order/order_banner.dart';
import 'package:starlyte/view/helper_widget/order/order_status.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class OrderListview extends StatefulWidget {
  final String status;
  const OrderListview({
    super.key,
    required this.status,
  });

  @override
  State<OrderListview> createState() => _OrderListviewState();
}

class _OrderListviewState extends State<OrderListview> {
  OrderController orderController = Get.put(OrderController());
  AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    orderController.getUserOrders = orderController.getOrderByUser(
      userId: authController.loginResponseDto.userDto!.userId ?? "",
      orderStatus: OrderStatus.orderStatusMap[widget.status]!.name,
      page: 0,
      size: 10,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: orderController.getUserOrders,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return AppLoading.showLoadingWidget(context);
        } else if (snapshot.data?.orderDtoList == null || snapshot.data!.orderDtoList!.isEmpty) {
          return SizedBox(
            child: Center(
              child: CustomText.heading12500(
                text: "Order not found",
                color: AppColors.black,
              ),
            ),
          );
        }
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
                return OrderBanner(
                  status: widget.status,
                  index: index,
                );
              },
            ),
            SizedBox(
              height: 10,
            ),
            if (snapshot.data?.totalPages != null && snapshot.data!.totalPages! >= 2)
              NumberPaginator(
                initialPage: snapshot.data?.number ?? 0,
                numberPages: snapshot.data!.totalPages ?? 1,
                onPageChange: (pageNo) async {
                  orderController.getUserOrders = orderController.getOrderByUser(
                    userId: authController.loginResponseDto.userDto!.userId ?? "",
                    orderStatus: OrderStatus.orderStatusMap[widget.status]!.name,
                    page: pageNo,
                  );
                  setState(() {});
                },
              ),
          ],
        );
      },
    );
  }
}
