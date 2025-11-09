import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_dropdown/app_dropdown.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/order/order_dto.dart';
import 'package:starlyte/model/ship_rocket/pickup_location_dto.dart';
import 'package:starlyte/model/ship_rocket/serviceability_response_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/order/order_status.dart';
import 'package:starlyte/view_model/order/order_controller.dart';

class CreateOrderBottomSheet {
  static void createOrderBottomSheet({
    required BuildContext context,
    required RxBool isCreate,
    required OrderDto orderDto,
  }) async {
    double width = MediaQuery.of(context).size.width;
    RxBool isB1Loading = false.obs;
    RxBool isB2Loading = false.obs;

    TextEditingController heightControlller = TextEditingController();
    TextEditingController widthController = TextEditingController();
    TextEditingController breadthController = TextEditingController();
    TextEditingController weightController = TextEditingController();
    // AuthController authController = Get.put(AuthController());
    OrderController orderController = Get.put(OrderController());
    final formKey = GlobalKey<FormState>();

    bool result = await orderController.getPickupAddress();

    if (!result) {
      Utils.toastMassage("Unable to fetch address");
      return;
    }

    ShippingAddressDto? shippingAddressDto = orderController.pickupAddressResponseDto.data?.shippingAddress?.first;
    CourierCompany? courierCompany;

    await Get.bottomSheet(
      enableDrag: true,
      backgroundColor: AppColors.white,
      isScrollControlled: true,
      Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          width: width,
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            color: AppColors.white,
          ),
          child: Form(
            key: formKey,
            child: Obx(
              () => (isCreate.value)
                  ? ListView(
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          height: 4,
                          width: 40,
                          margin: EdgeInsets.symmetric(
                            horizontal: (width / 2) - 40,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: AppColors.grey300,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            children: [
                              CustomText.heading16700(
                                text: "Create Order",
                                color: AppColors.black,
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: () {
                                  Get.back();
                                },
                                child: const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: Icon(Icons.close),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        if (orderController.pickupAddressResponseDto.data?.shippingAddress != null && orderController.pickupAddressResponseDto.data!.shippingAddress!.isNotEmpty)
                          AppDropdown<ShippingAddressDto>(
                            items: orderController.pickupAddressResponseDto.data!.shippingAddress!
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: CustomText.heading12500(
                                      text: e.name ?? "",
                                      color: AppColors.black,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              if (value == null) return;
                              shippingAddressDto = value;
                            },
                            hint: "Select Pickup Address",
                          ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: SizedBox(
                                // width: (width / 3) - 20,
                                child: AppTextfield(
                                  controller: heightControlller,
                                  keyboardType: TextInputType.number,
                                  hint: "height",
                                  validator: (value) {
                                    if (value != null && value.trim().isNotEmpty) {
                                      int? v = int.tryParse(value);
                                      if (v == null) {
                                        return "Please Enter Valid Data";
                                      }
                                      return null;
                                    } else {
                                      return "Enter Product height";
                                    }
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: SizedBox(
                                // width: (width / 3) - 20,
                                child: AppTextfield(
                                  controller: widthController,
                                  keyboardType: TextInputType.number,
                                  hint: "length",
                                  validator: (value) {
                                    if (value != null && value.trim().isNotEmpty) {
                                      int? v = int.tryParse(value);
                                      if (v == null) {
                                        return "Please Enter Valid Data";
                                      }
                                      return null;
                                    } else {
                                      return "Enter Product width";
                                    }
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: SizedBox(
                                // width: (width / 3) - 20,
                                child: AppTextfield(
                                  controller: breadthController,
                                  keyboardType: TextInputType.number,
                                  hint: "breadth",
                                  validator: (value) {
                                    if (value != null && value.trim().isNotEmpty) {
                                      int? v = int.tryParse(value);
                                      if (v == null) {
                                        return "Please Enter Valid Data";
                                      }
                                      return null;
                                    } else {
                                      return "Enter Product breadth";
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        AppTextfield(
                          controller: weightController,
                          keyboardType: TextInputType.number,
                          hint: "weight in grams",
                          validator: (value) {
                            if (value != null && value.trim().isNotEmpty) {
                              int? v = int.tryParse(value);
                              if (v == null) {
                                return "Please Enter Valid Data";
                              }
                              return null;
                            } else {
                              return "Please Enter weight";
                            }
                          },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        AppButton(
                          onPressed: () async {
                            if (!formKey.currentState!.validate()) return;
                            if (shippingAddressDto == null) return;
                            if (isB1Loading.value) return;
                            isB1Loading.value = true;
                            await orderController
                                .checkServiceability(
                              dropPin: orderDto.addressDto?.pincode ?? "",
                              pickUpPin: shippingAddressDto?.pinCode ?? "",
                              weight: double.parse(weightController.text.trim()) / 1000,
                            )
                                .then((value) {
                              if (value) {
                                // Utils.toastMassage("Password updated");
                                courierCompany = orderController.serviceabilityResponseDto?.data?.availableCourierCompanies.first;
                                isCreate.value = false;
                              }
                            }).onError((error, stackTrace) {});
                            isB1Loading.value = false;
                          },
                          title: (isB1Loading.value) ? Utils.loader(color: AppColors.white) : CustomText.heading12600(text: "Next"),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    )
                  : ListView(
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Container(
                          height: 4,
                          width: 40,
                          margin: EdgeInsets.symmetric(
                            horizontal: (width / 2) - 40,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: AppColors.grey300,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            children: [
                              CustomText.heading16700(
                                text: "Ship Order",
                                color: AppColors.black,
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: () {
                                  Get.back();
                                },
                                child: const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: Icon(Icons.close),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        if (orderController.serviceabilityResponseDto?.data?.availableCourierCompanies != null)
                          AppDropdown<CourierCompany>(
                            items: orderController.serviceabilityResponseDto!.data!.availableCourierCompanies
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: CustomText.heading12500(
                                      text: "${e.courierName} --> ₹ ${e.rate}",
                                      color: AppColors.black,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              if (value == null) return;
                              courierCompany = value;
                            },
                            hint: "Select Curier",
                          ),
                        const SizedBox(
                          height: 20,
                        ),
                        AppButton(
                          onPressed: () async {
                            if (courierCompany == null) return;
                            if (isB2Loading.value) return;
                            isB2Loading.value = true;
                            await orderController
                                .createShipRocketOrder(
                              orderId: orderDto.orderId ?? "",
                              pickupAddress: shippingAddressDto?.pickupLocation ?? "",
                              courierId: courierCompany!.courierCompanyId.toString(),
                              length: int.parse(widthController.text.trim()),
                              breadth: int.parse(breadthController.text.trim()),
                              height: int.parse(heightControlller.text.trim()),
                              weight: double.parse(weightController.text.trim()) / 1000,
                            )
                                .then((value) async {
                              if (value) {
                                await orderController
                                    .changeOrderStatus(
                                  orderId: orderDto.orderId ?? "",
                                  status: OrderStatus.orderStatusMap[OrderStatus.cancelled]!.name,
                                )
                                    .then(
                                  (value) {
                                    if (value) {
                                      Utils.toastMassage("shipped");
                                      AppRoute.back();
                                      AppRoute.back();
                                    }
                                  },
                                );
                              }
                            }).onError((error, stackTrace) {});
                            isB2Loading.value = false;
                          },
                          title: (isB2Loading.value) ? Utils.loader(color: AppColors.white) : CustomText.heading12600(text: "Ship"),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
