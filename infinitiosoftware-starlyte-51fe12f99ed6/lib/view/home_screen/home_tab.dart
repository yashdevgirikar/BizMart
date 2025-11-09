import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_buttons/app_button.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_app_bar.dart';
import 'package:starlyte/helper_widget.dart/custom_carousel_slider/custom_carousel_slider.dart';
import 'package:starlyte/model/category/category_dto.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/product/product_grid_view.dart';
import 'package:starlyte/view_model/category/category_controller.dart';
import 'package:starlyte/view_model/home/home_controller.dart';
import 'package:starlyte/view_model/product/product_controller.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  RxInt slider1Index = 0.obs;
  RxInt slider2Index = 0.obs;
  // late Future<dynamic> getProducts;
  HomeController homeController = Get.put(HomeController());
  CategoryController categoryController = Get.put(CategoryController());
  ProductController productController = Get.put(ProductController());
  @override
  void initState() {
    super.initState();
    if (categoryController.categoryList.isEmpty) {
      categoryController.getCatogory();
    }
    if (productController.randomProductList.isEmpty) {
      productController.getRamdomProduct();
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        const CustomAppBar(),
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
                CustomText.heading16700(
                  text: "Categories",
                  color: AppColors.black,
                ),
                CustomCarouselSlider(
                  height: 200,
                  categoryList: categoryController.categoryList,
                  categoryDto: CategoryDto(),
                  isCategory: true,
                ),
                // CustomText.heading16700(
                //   text: "Categories",
                //   color: AppColors.black,
                // ),
                // const SizedBox(
                //   height: 10,
                // ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //   children: [
                // categoriesComponent(
                //   color: AppColors.grey300,
                //   title: "Mobile Phones",
                //   subTitle: "",
                //   image: AppAssets.appLogo,
                //   onTap: () {},
                // ),
                //     _buySellComponent(
                //       color: AppColors.carPrimary4,
                //       title: "Sell Car",
                //       subTitle: "Made Easy and Simple from Home",
                //       image: AppAssets.sellCar,
                //       onTap: () {
                //         Get.toNamed(RouteName.carSellScreen);
                //       },
                //     ),
                //   ],
                // ),
                const SizedBox(
                  height: 10,
                ),
                CustomText.heading16700(
                  text: "Popular around you",
                  color: AppColors.black,
                ),
                const SizedBox(
                  height: 10,
                ),
                // FutureBuilder(
                //   future: getProducts,
                //   builder: (context, snapshot) {
                //     final bool result = snapshot.connectionState == ConnectionState.done;
                //     return Skeletonizer(
                //       enabled: !result,
                //       child: ProductGridView(
                //         productDtoList: productController.randomProductList,
                //       ),
                //     );
                //   },
                // ),
                Obx(
                  () => Skeletonizer(
                    enabled: productController.randomProductList.isEmpty,
                    child: ProductGridView(
                      productDtoList: productController.randomProductList.isNotEmpty
                          ? productController.randomProductList
                          : [
                              ProductDto(),
                              ProductDto(),
                              ProductDto(),
                              ProductDto(),
                              ProductDto(),
                              ProductDto(),
                              ProductDto(),
                              ProductDto(),
                              ProductDto(),
                            ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                // CarouselSlider.builder(
                //   itemCount: wcuImageUrls.length,
                //   itemBuilder: (context, index, realIndex) {
                //     return ClipRRect(
                //       borderRadius: BorderRadius.circular(16),
                //       child: Container(
                //         width: width - 20,
                //         color: AppColors.grey300,
                //         child: Image.network(
                //           wcuImageUrls[index],
                //           width: width - 20,
                //           fit: BoxFit.cover,
                //         ),
                //       ),
                //     );
                //   },
                //   options: CarouselOptions(
                //     height: 150,
                //     autoPlay: true,
                //     autoPlayInterval: const Duration(seconds: 3),
                //     autoPlayAnimationDuration: const Duration(milliseconds: 800),
                //     autoPlayCurve: Curves.fastOutSlowIn,
                //     enlargeCenterPage: true,
                //     enlargeFactor: 0.3,
                //     onPageChanged: (index, reason) => slider2Index.value = index,
                //     scrollDirection: Axis.horizontal,
                //     viewportFraction: 0.85,
                //     initialPage: 0,
                //     enableInfiniteScroll: true,
                //   ),
                // ),
                // const SizedBox(height: 10),
                // Obx(
                //   () => Center(
                //     child: AnimatedSmoothIndicator(
                //       activeIndex: slider2Index.value,
                //       count: wcuImageUrls.length,
                //       effect: const ExpandingDotsEffect(
                //         dotHeight: 10,
                //         dotWidth: 10,
                //         activeDotColor: AppColors.primary,
                //         dotColor: AppColors.grey300,
                //       ),
                //     ),
                //   ),
                // ),
                // const SizedBox(
                //   height: 10,
                // ),
                CustomText.heading16700(
                  text: "Need Help?",
                  color: AppColors.black,
                ),
                // const SizedBox(
                //   height: 10,
                // ),
                // AppButton(
                //   onPressed: () {},
                //   color: AppColors.grey300,
                //   borderRadius: BorderRadius.circular(8),
                //   title: Row(
                //     children: [
                //       Container(
                //         margin: const EdgeInsets.all(5),
                //         child: const Icon(
                //           Icons.call,
                //           color: AppColors.black,
                //         ),
                //       ),
                //       CustomText.heading12600(
                //         text: "Request a call back",
                //         color: AppColors.black,
                //       ),
                //       const Spacer(),
                //       const Icon(
                //         Icons.arrow_forward_ios,
                //         color: AppColors.black,
                //       ),
                //     ],
                //   ),
                // ),
                const SizedBox(
                  height: 10,
                ),
                AppButton(
                  onPressed: () async {
                    const phoneNumber = "+918875644908";
                    const whatsappUrl = "https://wa.me/$phoneNumber";

                    await launchUrl(Uri.parse(whatsappUrl));
                  },
                  color: AppColors.grey300,
                  borderRadius: BorderRadius.circular(8),
                  title: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.all(5),
                        child: const Icon(
                          Icons.chat_outlined,
                          color: AppColors.black,
                        ),
                      ),
                      CustomText.heading12600(
                        text: "Ask us on Whatsapp",
                        color: AppColors.black,
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.arrow_forward_ios,
                        color: AppColors.black,
                      ),
                    ],
                  ),
                ),
                // const SizedBox(
                //   height: 10,
                // ),
                // Row(
                //   children: [
                //     AppButton(
                //       onPressed: () {},
                //       color: AppColors.grey300,
                //       borderRadius: BorderRadius.circular(8),
                //       width: width * .5 - 25,
                //       title: Row(
                //         children: [
                //           Container(
                //             margin: const EdgeInsets.all(5),
                //             child: const Icon(
                //               Icons.feedback,
                //               color: AppColors.black,
                //             ),
                //           ),
                //           CustomText.heading12600(
                //             text: "FAQs",
                //             color: AppColors.black,
                //           ),
                //         ],
                //       ),
                //     ),
                //     const SizedBox(
                //       width: 10,
                //     ),
                //     AppButton(
                //       onPressed: () {},
                //       color: AppColors.grey300,
                //       borderRadius: BorderRadius.circular(8),
                //       width: width * .5 - 25,
                //       title: Row(
                //         children: [
                //           Container(
                //             margin: const EdgeInsets.all(5),
                //             child: const Icon(
                //               Icons.mail,
                //               color: AppColors.black,
                //             ),
                //           ),
                //           CustomText.heading12600(
                //             text: "Mail us",
                //             color: AppColors.black,
                //           ),
                //         ],
                //       ),
                //     ),
                //   ],
                // ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget categoriesComponent({
    required Color color,
    required String title,
    required String subTitle,
    required String image,
    GestureTapCallback? onTap,
  }) {
    double width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 100,
          width: width * .4,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: color,
          ),
          child: Column(
            children: [
              CustomText.heading16700(text: title),
              const SizedBox(height: 5),
              CustomText.body7400(text: subTitle),
              const Spacer(),
              SizedBox(
                height: 40,
                child: Image.asset(image),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
