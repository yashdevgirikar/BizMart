import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/address/address_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class AddressBanner extends StatelessWidget {
  final bool isCheckOut;
  final AddressDto addressDto;
  const AddressBanner({
    super.key,
    this.isCheckOut = false,
    required this.addressDto,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isCheckOut) {
          OrderController orderController = Get.put(OrderController());
          orderController.selectedAddress.value = addressDto;
          AppRoute.back();
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.grey100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.grey300),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText.heading12600(text: addressDto.name ?? "", color: AppColors.black),
                  const SizedBox(height: 2),
                  CustomText.heading12500(text: addressDto.contactInfo ?? "", color: AppColors.black),
                  const SizedBox(height: 2),
                  CustomText.body10500(text: addressDto.building ?? "", color: AppColors.black),
                  const SizedBox(height: 2),
                  CustomText.body10500(text: addressDto.locality ?? "", color: AppColors.black),
                  const SizedBox(height: 2),
                  CustomText.body10500(text: 'City: ${addressDto.city ?? ""}', color: AppColors.black),
                  const SizedBox(height: 2),
                  CustomText.body10500(text: 'State:  ${addressDto.state ?? ""}', color: AppColors.black),
                  const SizedBox(height: 2),
                  CustomText.body10500(text: 'Country: ${addressDto.country ?? ""}', color: AppColors.black),
                  const SizedBox(height: 2),
                  CustomText.body10500(text: 'Pastal Code: ${addressDto.pincode ?? ""}', color: AppColors.black),
                ],
              ),
            ),
            (true)
                ? const SizedBox()
                // ignore: dead_code
                : Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        onPressed: () {
                          // Handle edit action
                        },
                        icon: const Icon(Icons.edit, color: AppColors.primary),
                      ),
                      IconButton(
                        onPressed: () {
                          // Handle delete action
                        },
                        icon: const Icon(Icons.delete, color: AppColors.error),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
