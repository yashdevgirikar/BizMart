// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/app_text.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/model/product/model_dto.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/app_confirm_diallog/app_confirm_diallog.dart';
import 'package:starlyte/view/helper_widget/app_images/app_memory_image.dart';
import 'package:starlyte/view/home_screen/home_screen.dart';
import 'package:starlyte/view/login_screens/login_screen.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/cart/cart_controller.dart';
import 'package:starlyte/view_model/favourite/favourite_controller.dart';
import 'package:starlyte/view_model/product/product_controller.dart';

class ProductScreen extends StatefulWidget {
  final ProductDto productDto;
  const ProductScreen({
    super.key,
    required this.productDto,
  });

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  RxInt slider1Index = 0.obs;
  RxBool isLoading = false.obs;
  late Future<dynamic> productDetails;
  final formKey = GlobalKey<FormState>();
  ProductController productController = Get.put(ProductController());
  CartController cartController = Get.put(CartController());
  AuthController authController = Get.put(AuthController());

  Set<Map<String, dynamic>> modelList = {};

  @override
  void initState() {
    super.initState();
    productDetails = productController.getProductDetails(productId: widget.productDto.id);
  }

  @override
  void dispose() {
    super.dispose();
    productController.productDetails = null;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Product Details",
              icon: Icons.favorite,
              onTap: () async {
                if (!await authController.isLogedIn()) {
                  Utils.toastMassage("Please login first");
                  return;
                }
                AppConfirmDiallog.showAppConfirmDiallog(
                  context,
                  ok: () async {
                    await Get.put(FavouriteController())
                        .addFavourite(
                      userId: authController.loginResponseDto.userDto?.userId ?? "",
                      productId: widget.productDto.id ?? "",
                    )
                        .then((value) {
                      if (value) {
                        AppRoute.back();
                        Utils.toastMassage("Added to Favourites");
                      }
                    });
                  },
                  cancel: () {},
                  title: "Add to Favourites",
                );
              },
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
                child: FutureBuilder(
                    future: productDetails,
                    builder: (context, snapshot) {
                      bool result = productController.productDetails == null;

                      return Skeletonizer(
                        enabled: result,
                        child: ListView(
                          padding: const EdgeInsets.all(0),
                          physics: const ScrollPhysics(),
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            Obx(
                              () {
                                return CarouselSlider.builder(
                                  itemCount: result ? 1.obs.value : productController.productDetails?.imageDtoList?.length.obs.value,
                                  itemBuilder: (context, index, realIndex) {
                                    // File file = productController.productDetails != null && productController.productDetails!.imageDtoList != null ? productController.productDetails!.imageDtoList![index].fileData ?? File("") : File("");
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Container(
                                          width: width - 20,
                                          height: height / 2,
                                          color: AppColors.grey300,
                                          child: AppMemoryImage(
                                            // file: file,
                                            data: productController.productDetails != null && productController.productDetails!.imageDtoList != null ? productController.productDetails!.imageDtoList![index].fileData ?? Uint8List(0) : Uint8List(0),
                                            boxFit: BoxFit.cover,
                                          )),
                                    );
                                  },
                                  options: CarouselOptions(
                                    height: (kIsWeb) ? height / 2 : height / 2.5,
                                    autoPlay: false,
                                    autoPlayInterval: const Duration(seconds: 3),
                                    autoPlayAnimationDuration: const Duration(milliseconds: 800),
                                    autoPlayCurve: Curves.fastOutSlowIn,
                                    enlargeCenterPage: true,
                                    enlargeFactor: 1,
                                    onPageChanged: (index, reason) => slider1Index.value = index,
                                    scrollDirection: Axis.horizontal,
                                    viewportFraction: (kIsWeb && width > 700) ? .5 : 1,
                                    initialPage: 0,
                                    enableInfiniteScroll: true,
                                  ),
                                );
                              },
                            ),
                            // const SizedBox(height: 10),
                            // GestureDetector(
                            //   onTap: () {},
                            //   child: const Icon(
                            //     Icons.view_in_ar_outlined,
                            //     size: 20,
                            //   ),
                            // ),
                            const SizedBox(height: 10),
                            Obx(
                              () => Center(
                                child: AnimatedSmoothIndicator(
                                  activeIndex: slider1Index.value,
                                  count: 1.obs.value,
                                  effect: const ExpandingDotsEffect(
                                    dotHeight: 10,
                                    dotWidth: 10,
                                    activeDotColor: AppColors.primary,
                                    dotColor: AppColors.grey300,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            // Row(
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     const Spacer(),
                            //     const RatingWidget(starCount: 4.0),
                            //     // const SizedBox(
                            //     //   width: 5,
                            //     // ),
                            //     // CustomText.body8500(
                            //     //   text: "359 reviews",
                            //     //   color: AppColors.black,
                            //     // ),
                            //   ],
                            // ),
                            CustomText.heading12600(
                              text: "${productController.productDetails?.name}",
                              color: AppColors.black,
                            ),
                            CustomText.body10500(
                              text: "MOQ: ${productController.productDetails?.moq}",
                              color: AppColors.black,
                            ),
                            // const SizedBox(
                            //   height: 5,
                            // ),
                            CustomText.body10500(
                              text: "MRP: ${Utils.formatPrice(productController.productDetails?.mrp.toString())}",
                              color: AppColors.black,
                            ),

                            CustomText.body10500(
                              text: "Selling Price: ${Utils.formatPrice(productController.productDetails?.sellingPrice.toString())}",
                              color: AppColors.black,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Form(
                              key: formKey,
                              child: productController.productDetails != null && productController.productDetails!.modelList != null
                                  ? ListView.builder(
                                      padding: const EdgeInsets.all(0),
                                      physics: const ScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: productController.productDetails?.modelList?.length,
                                      itemBuilder: (context, index) {
                                        ModelDto? model = productController.productDetails?.modelList?[index];
                                        return _modelBanner(
                                          width: width,
                                          title: "${model?.name}",
                                          quantityController: model!.count,
                                          moq: widget.productDto.moq ?? 5,
                                        );
                                      },
                                      // children: [
                                      //   ...productController.productDetails!.modelList!.map(
                                      //     (e) {
                                      //       TextEditingController modelCount = TextEditingController();
                                      //       return _modelBanner(
                                      //         width: width,
                                      //         title: "${e.name}",
                                      //         quantityController: modelCount,
                                      //       );
                                      //     },
                                      //   ),
                                      // ],
                                    )
                                  : const SizedBox(),
                            ),
                            // _companyBanner(
                            //   width: width,
                            //   title: "Company: Apple",
                            // ),
                            // const SizedBox(
                            //   height: 10,
                            // ),
                            // GridView(
                            //   shrinkWrap: true,
                            //   physics: const NeverScrollableScrollPhysics(),
                            //   // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            //     crossAxisCount: 4,
                            //     mainAxisSpacing: 10,
                            //     crossAxisSpacing: 10,
                            //     childAspectRatio: 3,
                            //   ),
                            //   children: [
                            //     // ...widget.carDto.carFeatureDtoList!.map(
                            //     //   (feature) => SizedBox(
                            //     //     height: 20,
                            //     //     child: _specificationBanner(
                            //     //       width: width * .25 - 15,
                            //     //       title: feature.value ?? "",
                            //     //     ),
                            //     //   ),
                            //     // ),
                            //   ],
                            // ),
                            // const SizedBox(
                            //   height: 10,
                            // ),
                            // Row(
                            //   children: [
                            //     _offerBanner(
                            //       title: "EMI Starts",
                            //       subTitle: "2300/per month",
                            //       message: "Interest calculated at 9.8% for 60 months",
                            //       width: width * .5 - 25,
                            //     ),
                            //     const Spacer(),
                            //     _offerBanner(
                            //       title: "EMI Starts",
                            //       subTitle: "2300/per month",
                            //       message: "Interest calculated at 9.8% for 60 months",
                            //       width: width * .5 - 25,
                            //     ),
                            //   ],
                            // ),
                            const SizedBox(
                              height: 10,
                            ),
                            _offerBanner(
                              subTitle: "Details",
                              message: widget.productDto.description ?? "",
                              width: width - 40,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                      );
                    }),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            AppButton(
              width: width - 40,
              color: AppColors.primary,
              onPressed: () async {
                bool result = formKey.currentState!.validate();
                if (!await authController.isLogedIn()) {
                  AppRoute.to(page: LoginScreen());
                  return;
                }
                if (result) {
                  modelList.clear();
                  for (var i in productController.productDetails!.modelList!) {
                    int quantity = int.tryParse(i.count.text.trim()) ?? 0;
                    if (quantity != 0) {
                      modelList.add(
                        {"productModelId": i.id, "quantity": quantity},
                      );
                    }
                  }
                  if (modelList.isEmpty) {
                    Utils.toastMassage("Please add quantities");
                    return;
                  }
                  if (isLoading.value) return;
                  isLoading.value = true;
                  await cartController
                      .addToCart(
                    userId: authController.loginResponseDto.userDto?.userId ?? "",
                    productId: widget.productDto.id ?? "",
                    models: modelList.toList(),
                  )
                      .then((value) {
                    if (value) {
                      Utils.toastMassage("Added to Cart");
                      AppRoute.offAll(page: const HomeScreen());
                    }
                  }).onError((error, stackTrace) {});
                }
                isLoading.value = false;
              },
              title: Obx(
                () => isLoading.value
                    ? Utils.loader(color: AppColors.white)
                    : CustomText.heading12600(
                        text: "Add to cart",
                      ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }

  // Widget _featureBanner({
  //   required String title,
  //   required String subTitle,
  //   required String image,
  // }) {
  //   return Column(
  //     children: [
  //       SizedBox(
  //         height: 20,
  //         width: 20,
  //         child: Image.asset(
  //           image,
  //         ),
  //       ),
  //       const SizedBox(
  //         height: 5,
  //       ),
  //       CustomText.body10500(
  //         text: title,
  //         color: AppColors.black,
  //       ),
  //       CustomText.heading12600(
  //         text: subTitle,
  //         color: AppColors.black,
  //       ),
  //     ],
  //   );
  // }

  Widget _modelBanner({
    required double width,
    Color color = AppColors.grey200,
    required String title,
    required TextEditingController quantityController,
    int moq = 5,
  }) {
    return Container(
      // height: 30,
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      margin: const EdgeInsets.only(bottom: 5),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: color,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: CustomText.heading12600(
              text: title,
              color: AppColors.black,
            ),
          ),
          SizedBox(
            width: 100,
            child: AppTextfield(
              controller: quantityController,
              keyboardType: TextInputType.number,
              hint: 'Quantity',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return null;
                }
                final intValue = int.tryParse(value);
                if (intValue == null || intValue < moq) {
                  return 'MOQ is $moq';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _offerBanner({
    String? title,
    required String subTitle,
    required String message,
    required double width,
  }) {
    return Container(
      //height: 80,
      width: width,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: AppColors.grey300,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          (title != null)
              ? CustomText.heading12500(
                  text: title,
                  color: AppColors.primary,
                )
              : const SizedBox(),
          (title != null)
              ? const SizedBox(
                  height: 5,
                )
              : const SizedBox(),
          CustomText.heading12600(
            text: subTitle,
            color: AppColors.black,
          ),
          const SizedBox(
            height: 5,
          ),
          AppText(
            text: message,
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: AppColors.black,
            maxLines: 50,
          ),
        ],
      ),
    );
  }
}
