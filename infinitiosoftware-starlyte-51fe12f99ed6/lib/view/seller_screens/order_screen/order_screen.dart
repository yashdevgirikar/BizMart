
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/order/order_status.dart';
import 'package:starlyte/view/helper_widget/order/seller_order/seller_order_listview.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  RxBool isLoading = false.obs;
  OrderController orderController = Get.put(OrderController());
  AuthController authController = Get.put(AuthController());

  List<String> status = [
    OrderStatus.received,
    OrderStatus.confirmed,
    OrderStatus.packed,
    OrderStatus.shipped,
    OrderStatus.inTransit,
    OrderStatus.outForDelivery,
    OrderStatus.delivered,
    OrderStatus.rtoInitiated,
    OrderStatus.rtoDelivered,
    OrderStatus.cancelled,
  ];

  @override
  void initState() {
    super.initState();
    orderController.getShipRocketToken();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: DefaultTabController(
          length: status.length,
          child: Column(
            children: [
              CustomSimpleAppBar(
                title: "My Orders",
                isBackButton: true,
                onTap: () {},
              ),
              const Divider(height: 1),
              TabBar(
                isScrollable: true,
                indicatorColor: AppColors.primary,
                padding: const EdgeInsets.all(0),
                tabAlignment: TabAlignment.start,
                tabs: [
                  ...status.map(
                    (m) {
                      return Tab(
                        icon: CustomText.heading12600(
                          text: m,
                          color: AppColors.black,
                        ),
                      );
                    },
                  ),
                ],
              ),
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
                  child: TabBarView(
                    children: [
                      ...status.map(
                        (m) {
                          return SellerOrderListview(
                            status: m,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
