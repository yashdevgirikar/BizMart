import 'package:flutter/material.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/view/seller_screens/category_screens/select_category_screen.dart';
import 'package:starlyte/view/seller_screens/catlog_screen/catlog_screen.dart';
import 'package:starlyte/view/seller_screens/order_screen/order_screen.dart';
import 'package:starlyte/view/seller_screens/payment_history_screen/payment_history_screen.dart';

class SellerDashboard extends StatefulWidget {
  const SellerDashboard({super.key});

  @override
  State<SellerDashboard> createState() => _SellerDashboardState();
}

class _SellerDashboardState extends State<SellerDashboard> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Seller Dashboard",
              // icon: Icons.help_outline_sharp,
              isBackButton: false,
              onTap: () {},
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
                    _customListTile(
                      icon: const Icon(
                        Icons.add_shopping_cart_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Add Products",
                      color: AppColors.black,
                      onTap: () {
                        AppRoute.to(
                          page: const SelectCategoryScreen(
                            id: "",
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _customListTile(
                      icon: const Icon(
                        Icons.shopping_bag_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Orders",
                      color: AppColors.black,
                      onTap: () {
                        AppRoute.to(page: const OrderScreen());
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _customListTile(
                      icon: const Icon(
                        Icons.category_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Catlog",
                      color: AppColors.black,
                      onTap: () {
                        AppRoute.to(page: const CatlogScreen());
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _customListTile(
                      icon: const Icon(
                        Icons.payment,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Payment Details",
                      color: AppColors.black,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _customListTile(
                      icon: const Icon(
                        Icons.notes_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      title: "Transaction History",
                      color: AppColors.black,
                      onTap: () {
                        AppRoute.to(page: const PaymentHistoryScreen());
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

  Widget _customListTile({
    required Icon icon,
    required String title,
    required Color color,
    GestureTapCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.grey300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const SizedBox(
              width: 20,
            ),
            icon,
            const SizedBox(
              width: 20,
            ),
            CustomText.heading12600(
              text: title,
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}
