import 'package:flutter/material.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/model/order/order_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/order/seller_order/order_details_banner.dart';

class OrderDetailsScreen extends StatefulWidget {
  final OrderDto orderDto;
  final String status;
  const OrderDetailsScreen({super.key, required this.orderDto, required this.status});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Order Details",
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
                    OrderDetailsBanner(
                      status: widget.status,
                      orderDto: widget.orderDto,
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
