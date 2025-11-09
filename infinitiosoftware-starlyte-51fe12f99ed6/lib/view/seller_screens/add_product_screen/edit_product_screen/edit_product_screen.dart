
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/helper_widget.dart/image_picker_banner/image_picker_banner.dart';
import 'package:starlyte/model/image/image_dto.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/custom_image_picker.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/app_confirm_diallog/app_confirm_diallog.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/product/edit_product_controller.dart';

class EditProductScreen extends StatefulWidget {
  final ProductDto productDto;
  const EditProductScreen({
    super.key,
    required this.productDto,
  });

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  // List<String> sellingFormatList = ["Piece", "KG", "Litre"];
  List<String> statusList = ["Public", "Private"];
  RxBool isLoading = false.obs;
  final formKey = GlobalKey<FormState>();
  // editProductController editProductController = Get.put(editProductController());
  EditProductController editProductController = Get.put(EditProductController());
  AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    editProductController.updateFields(productDto: widget.productDto);
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Edit Product",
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
                                Uint8List fileData = await image.readAsBytes();
                                editProductController.imageList.add(ImageDto(fileData: fileData, fileName: image.name));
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
                                children: editProductController.imageList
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
                                            image: MemoryImage(e.fileData ?? Uint8List(1)),
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                        child: GestureDetector(
                                          onTap: () {
                                            // editProductController.imageList.remove(e);
                                            bool isDeleteLoading = false;
                                            if (e.imageUUID != null) {
                                              AppConfirmDiallog.showAppConfirmDiallog(
                                                context,
                                                ok: () async {
                                                  if (isDeleteLoading) return;
                                                  isDeleteLoading = true;
                                                  bool result = await editProductController.deleteImageById(id: e.imageUUID!);

                                                  if (result) {
                                                    editProductController.imageList.remove(e);
                                                  }
                                                  isDeleteLoading = false;
                                                  AppRoute.back();
                                                },
                                                cancel: () {},
                                                title: "want to delete!",
                                              );
                                            } else {
                                              editProductController.imageList.remove(e);
                                            }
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
                        controller: editProductController.nameController,
                        label: "Product Name",
                        hint: "",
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
                        controller: editProductController.descriptionController,
                        label: "Product Description",
                        hint: "",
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
                              controller: editProductController.modelController,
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
                              if (editProductController.modelController.text.trim().isNotEmpty) {
                                editProductController.modelList.add({"name": editProductController.modelController.text});
                                editProductController.modelController.clear();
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
                            children: editProductController.modelList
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
                                            text: e["name"] ?? "",
                                            color: AppColors.black,
                                          ),
                                          const Spacer(),
                                          (e["id"] == null)
                                              ? GestureDetector(
                                                  onTap: () {
                                                    editProductController.modelList.remove(e);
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
                                                )
                                              : SizedBox(),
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
                      //     editProductController.selectedSellingFormat = value;
                      //   },
                      //   hint: "Select Selling Category",
                      // ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: editProductController.moqController,
                        label: "Minimum Order Quantity",
                        hint: "",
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
                        controller: editProductController.mrpController,
                        label: "MRP",
                        hint: "",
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
                        controller: editProductController.sellingPriceController,
                        label: "Selling Price (Excluding Tax)",
                        hint: "",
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
                        controller: editProductController.taxController,
                        label: "Tax Percentage",
                        hint: "",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter tax";
                          } else if (double.tryParse(value) == null) {
                            return "enter valid tax";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      AppTextfield(
                        controller: editProductController.skuController,
                        label: "Product SKU",
                        hint: "",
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
                        controller: editProductController.weightController,
                        label: "Product weight (in grams)",
                        hint: "",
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
                        controller: editProductController.quantityController,
                        label: "Product Quantity",
                        hint: "",
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter quantity";
                          }
                          return null;
                        },
                      ),
                      // const SizedBox(
                      //   height: 10,
                      // ),
                      // AppDropdown<String>(
                      //   items: statusList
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
                      //     editProductController.selectedStatus = value;
                      //   },
                      //   hint: "Select Status",
                      // ),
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
                        text: "Edit Product",
                      ),
              ),
              width: width - 40,
              onPressed: () async {
                bool result = formKey.currentState!.validate();
                if (!result) return;
                if (isLoading.value) return;
                isLoading.value = true;
                if (editProductController.modelList.isEmpty) {
                  editProductController.modelList.add({"name": editProductController.nameController.text});
                }
                await editProductController
                    .editProduct(
                  id: widget.productDto.id ?? "",
                  name: editProductController.nameController.text,
                  mrp: double.tryParse(editProductController.mrpController.text) ?? 0.0,
                  sellingPrice: double.tryParse(editProductController.sellingPriceController.text) ?? 0.0,
                  moq: int.tryParse(editProductController.moqController.text) ?? 0,
                  tax: double.tryParse(editProductController.taxController.text) ?? 0.0,
                  sku: editProductController.skuController.text,
                  status: editProductController.selectedStatus ?? "PUBLIC",
                  discription: editProductController.descriptionController.text,
                  weight: double.tryParse(editProductController.weightController.text) ?? 0.0,
                  quantity: int.tryParse(editProductController.quantityController.text) ?? 0,
                  oldModels: editProductController.modelList.where((e) => e['id'] != null).toList(),
                  models: editProductController.modelList.where((e) => e['id'] == null).toList(),
                )
                    .then((value) {
                  if (value) {
                    Utils.toastMassage("Product Edited");
                    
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
