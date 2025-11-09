import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_dropdown/app_dropdown.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/helper_widget.dart/image_picker_banner/image_picker_banner.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/custom_image_picker.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view_model/product/add_product_controller.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

class AddProductScreen extends StatefulWidget {
  final String categoryId;
  final String subCatecoryId;
  const AddProductScreen({
    super.key,
    required this.categoryId,
    required this.subCatecoryId,
  });

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  // List<String> sellingFormatList = ["Piece", "KG", "Litre"];
  List<String> statusList = ["Public", "Private"];
  RxBool isLoading = false.obs;
  final formKey = GlobalKey<FormState>();
  AddProductController addProductController = Get.put(AddProductController());
  AuthController authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Add Product",
              onTap: () {},
              isBackButton: true,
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
                child: Form(
                  key: formKey,
                  child: ListView(
                    padding: const EdgeInsets.all(0),
                    physics: const ScrollPhysics(),
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              ImageSource? source = await ImagePickerBanner().pickImageFrom();
                              if (source == null) return;
                              XFile? image = await CustomImagePicker.pickImage(source: source);
                              if (image != null) {
                                addProductController.imageList.add(File(image.path));
                                log("${File(image.path).lengthSync()}");
                              }
                            },
                            child: Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: AppColors.grey100,
                                border: Border.all(
                                  color: AppColors.grey300,
                                ),
                              ),
                              child: const Icon(
                                Icons.add_a_photo_outlined,
                                size: 50,
                                color: AppColors.grey500,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Obx(
                            () => SizedBox(
                              height: 100,
                              width: width - 150,
                              child: ListView(
                                padding: const EdgeInsets.all(0),
                                // shrinkWrap: true,
                                physics: const ScrollPhysics(),
                                scrollDirection: Axis.horizontal,
                                children: addProductController.imageList
                                    .map(
                                      (e) => Container(
                                        height: 100,
                                        width: 100,
                                        alignment: Alignment.topRight,
                                        margin: const EdgeInsets.only(left: 10),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: AppColors.grey300,
                                          image: DecorationImage(
                                            image: FileImage(e),
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                        child: GestureDetector(
                                          onTap: () {
                                            addProductController.imageList.remove(e);
                                          },
                                          child: Container(
                                            height: 25,
                                            width: 25,
                                            margin: const EdgeInsets.all(5),
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: AppColors.error,
                                              borderRadius: BorderRadius.circular(50),
                                            ),
                                            child: const Icon(
                                              Icons.close_rounded,
                                              color: AppColors.white,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.nameController,
                        hint: "Product Name",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter name";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.descriptionController,
                        hint: "Product Description",
                        maxLines: 4,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter name";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: width - 150,
                            child: AppTextfield(
                              controller: addProductController.modelController,
                              hint: "Product Model",
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          AppButton(
                            width: 100,
                            title: CustomText.heading12600(
                              text: "Add",
                            ),
                            onPressed: () {
                              if (addProductController.modelController.text.trim().isNotEmpty) {
                                addProductController.modelList.add(addProductController.modelController.text);
                                addProductController.modelController.clear();
                              } else {}
                            },
                          ),
                        ],
                      ),
                      Obx(
                        () => SizedBox(
                          child: ListView(
                            padding: const EdgeInsets.all(0),
                            shrinkWrap: true,
                            physics: const ScrollPhysics(),
                            children: addProductController.modelList
                                .map(
                                  (e) => Container(
                                      height: 50,
                                      alignment: Alignment.center,
                                      margin: const EdgeInsets.only(top: 10),
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: AppColors.grey300,
                                      ),
                                      child: Row(
                                        children: [
                                          CustomText.heading12500(
                                            text: e,
                                            color: AppColors.black,
                                          ),
                                          const Spacer(),
                                          GestureDetector(
                                            onTap: () {
                                              addProductController.modelList.remove(e);
                                            },
                                            child: Container(
                                              height: 25,
                                              width: 25,
                                              margin: const EdgeInsets.all(5),
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                color: AppColors.error,
                                                borderRadius: BorderRadius.circular(50),
                                              ),
                                              child: const Icon(
                                                Icons.close_rounded,
                                                color: AppColors.white,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ],
                                      )),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                      // const SizedBox(
                      //   height: 10,
                      // ),
                      // AppDropdown<String>(
                      //   items: sellingFormatList
                      //       .map(
                      //         (e) => DropdownMenuItem(
                      //           value: e,
                      //           child: CustomText.heading12500(
                      //             text: e,
                      //             color: AppColors.black,
                      //           ),
                      //         ),
                      //       )
                      //       .toList(),
                      //   onChanged: (value) {
                      //     log("value: $value");
                      //     addProductController.selectedSellingFormat = value;
                      //   },
                      //   hint: "Select Selling Category",
                      // ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.moqController,
                        hint: "Minimum Order Quantity",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter moq";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.mrpController,
                        hint: "MRP",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter mrp";
                          } else if (double.tryParse(value) == null) {
                            return "enter valid mrp";
                          } else if (double.parse(value) <= 0.0) {
                            return "amount can't be zero";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.sellingPriceController,
                        hint: "Selling Price (Excluding Tax)",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter selling price";
                          } else if (double.tryParse(value) == null) {
                            return "enter valid price";
                          } else if (double.parse(value) <= 0.0) {
                            return "amount can't be zero";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.taxController,
                        hint: "Tax Percentage",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter tax";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.skuController,
                        hint: "Product SKU",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter sku";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.weightController,
                        hint: "Product weight (in grams)",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter weight";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: addProductController.quantityController,
                        hint: "Product Quantity",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter quantity";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppDropdown<String>(
                        items: statusList
                            .map(
                              (e) => DropdownMenuItem(
                                value: e,
                                child: CustomText.heading12500(
                                  text: e,
                                  color: AppColors.black,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          log("value: $value");
                          addProductController.selectedStatus = value;
                        },
                        hint: "Select Status",
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            AppButton(
              title: Obx(
                () => isLoading.value
                    ? Utils.loader(color: AppColors.white)
                    : CustomText.heading12600(
                        text: "Add Product",
                      ),
              ),
              width: width - 40,
              onPressed: () async {
                bool result = formKey.currentState!.validate();
                if (!result) return;
                if (isLoading.value) return;
                isLoading.value = true;
                if (addProductController.modelList.isEmpty) {
                  addProductController.modelList.add(addProductController.nameController.text);
                }
                await addProductController
                    .addPProduct(
                  userId: authController.loginResponseDto.userDto?.userId ?? "",
                  name: addProductController.nameController.text,
                  categoryId: widget.categoryId,
                  subCategoryId: widget.subCatecoryId,
                  mrp: double.tryParse(addProductController.mrpController.text) ?? 0.0,
                  sellingPrice: double.tryParse(addProductController.sellingPriceController.text) ?? 0.0,
                  moq: int.tryParse(addProductController.moqController.text) ?? 0,
                  tax: double.tryParse(addProductController.taxController.text) ?? 0.0,
                  sku: addProductController.skuController.text,
                  status: addProductController.selectedStatus ?? "PUBLIC",
                  discription: addProductController.descriptionController.text,
                  weight: double.tryParse(addProductController.weightController.text) ?? 0.0,
                  quantity: int.tryParse(addProductController.quantityController.text) ?? 0,
                  models: addProductController.modelList.map((e) => {"name": e}).toList(),
                )
                    .then((value) {
                  if (value) {
                    Utils.toastMassage("Product Added");
                  }
                  AppRoute.back();
                }).onError((error, stackTrace) {});
                isLoading.value = false;
              },
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
