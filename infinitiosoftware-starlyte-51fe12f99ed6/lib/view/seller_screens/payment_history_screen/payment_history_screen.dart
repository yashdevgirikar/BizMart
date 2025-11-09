

import 'package:flutter/material.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

  final List<Map<String, String>> paymentHistory = const [
    {'date': '10 June 2025', 'amount': '₹1,500', 'status': 'Paid', 'method': 'UPI'},
    {'date': '01 June 2025', 'amount': '₹1,500', 'status': 'Paid', 'method': 'Credit Card'},
    {'date': '22 May 2025', 'amount': '₹1,500', 'status': 'Paid', 'method': 'Net Banking'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            const CustomSimpleAppBar(title: 'Payment History'),
            const Divider(height: 1),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ListView.separated(
                  padding: const EdgeInsets.only(top: 10),
                  physics: const ScrollPhysics(),
                  itemCount: paymentHistory.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = paymentHistory[index];
                    return Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: AppColors.grey100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.grey300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText.heading12600(text: item['date'] ?? '', color: AppColors.black),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText.heading12500(text: 'Amount:', color: AppColors.black),
                              CustomText.heading12500(text: item['amount'] ?? '', color: AppColors.black),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText.heading12500(text: 'Status:', color: AppColors.black),
                              CustomText.heading12500(
                                text: item['status'] ?? '',
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText.heading12500(text: 'Payment Method:', color: AppColors.black),
                              CustomText.heading12500(text: item['method'] ?? '', color: AppColors.black),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
