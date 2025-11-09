import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/address/address_listview.dart';
import 'package:starlyte/view_model/address/address_controller.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

import '../../utils/utils.dart';

class AddressScreen extends StatefulWidget {
  final bool isCheckOut;
  const AddressScreen({super.key, required this.isCheckOut});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final formKey = GlobalKey<FormState>();
  RxBool isLoading = false.obs;
  RxBool isAddressFormVisible = false.obs;
  AddressController addressController = Get.put(AddressController());
  AuthController authController = Get.put(AuthController());
  late Future<dynamic> getAddress;

  TextEditingController nameController = TextEditingController();
  TextEditingController contactInfoController = TextEditingController();
  TextEditingController buildingController = TextEditingController();
  TextEditingController localityController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController pincodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getAddress = addressController.getAddressByUser(
      userId: authController.loginResponseDto.userDto?.userId ?? "",
    );
    // if (addressController.addressResponseDto.addressDtoList != null) {
    //   getAddress = addressController.getAddressByUser(
    //     userId: authController.loginResponseDto.userDto?.userId ?? "",
    //   );
    // } else {
    //   getAddress = _getAddress();
    // }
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
              title: "Address",
              onTap: () {
                isAddressFormVisible.value = !isAddressFormVisible.value;
              },
              icon: Icons.add_location_alt_outlined,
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
                    Obx(
                      () => (isAddressFormVisible.value)
                          ? Form(
                              key: formKey,
                              child: ListView(
                                shrinkWrap: true,
                                padding: const EdgeInsets.all(0),
                                physics: const ScrollPhysics(),
                                children: [
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  AppTextfield(
                                    controller: nameController,
                                    hint: "Name",
                                    focusNode: FocusNode(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter name";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  AppTextfield(
                                    controller: contactInfoController,
                                    hint: "Contact Number",
                                    focusNode: FocusNode(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter contact info";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  AppTextfield(
                                    controller: buildingController,
                                    hint: "Building/Apartment No.",
                                    focusNode: FocusNode(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter building name";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  AppTextfield(
                                    controller: localityController,
                                    hint: "Street/Locality",
                                    focusNode: FocusNode(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter locality";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  AppTextfield(
                                    controller: cityController,
                                    hint: "City",
                                    focusNode: FocusNode(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter city";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  AppTextfield(
                                    controller: stateController,
                                    hint: "State",
                                    focusNode: FocusNode(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter state";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  AppTextfield(
                                    controller: countryController,
                                    hint: "Country",
                                    focusNode: FocusNode(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter country";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  AppTextfield(
                                    controller: pincodeController,
                                    hint: "Postal Code",
                                    focusNode: FocusNode(),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Enter postal code";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  // Row(
                                  //   children: [
                                  //     const Icon(
                                  //       Icons.gps_fixed_outlined,
                                  //       color: AppColors.primary,
                                  //       size: 20,
                                  //     ),
                                  //     CustomText.heading12600(
                                  //       text: "Auto detect",
                                  //       color: AppColors.black,
                                  //     ),
                                  //   ],
                                  // ),
                                  // const SizedBox(
                                  //   height: 10,
                                  // ),
                                  AppButton(
                                    onPressed: () async {
                                      if (!formKey.currentState!.validate()) return;
                                      if (isLoading.value) return;
                                      isLoading.value = true;
                                      await addressController
                                          .createAddress(
                                        userId: authController.loginResponseDto.userDto?.userId ?? "",
                                        name: nameController.text.trim(),
                                        contactInfo: contactInfoController.text.trim(),
                                        building: buildingController.text.trim(),
                                        locality: localityController.text.trim(),
                                        city: cityController.text.trim(),
                                        state: stateController.text.trim(),
                                        country: countryController.text.trim(),
                                        pincode: pincodeController.text.trim(),
                                      )
                                          .then((value) async {
                                        if (value) {
                                          await addressController.getAddressByUser(
                                            userId: authController.loginResponseDto.userDto?.userId ?? "",
                                          );
                                          isAddressFormVisible.value = false;
                                        }
                                      }).onError((error, stacktrace) {});
                                      isLoading.value = false;
                                    },
                                    title: Obx(
                                      () => (isLoading.value)
                                          ? Utils.loader(color: AppColors.white)
                                          : CustomText.heading12600(
                                              text: "Save",
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox(),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    FutureBuilder(
                      future: getAddress,
                      builder: (context, snapshot) {
                        final bool result = snapshot.connectionState == ConnectionState.done;
                        return Skeletonizer(
                          enabled: !result,
                          child: AddressListview(
                            addressDtoList: addressController.addressResponseDto.addressDtoList ?? [],
                            isCheckOut: widget.isCheckOut,
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
            // const SizedBox(
            //   height: 10,
            // ),
            // AppButton(
            //   width: width - 40,
            //   onPressed: () async {
            //     isLoading.value = true;
            //     await Future.delayed(const Duration(seconds: 2));
            //     isLoading.value = false;
            //   },
            //   title: Obx(
            //     () => (isLoading.value)
            //         ? Utils.loader(color: AppColors.white)
            //         : CustomText.heading12600(
            //             text: "Confirm",
            //           ),
            //   ),
            // ),
            // const SizedBox(
            //   height: 10,
            // ),
          ],
        ),
      ),
    );
  }
}
