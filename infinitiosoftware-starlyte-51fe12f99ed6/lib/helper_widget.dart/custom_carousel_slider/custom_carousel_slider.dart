
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/category/category_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/view/categories/categories_screen.dart';
import 'package:starlyte/view/categories/subcategories_screen.dart';
import 'package:starlyte/view/helper_widget/app_images/app_memory_image.dart';

// ignore: must_be_immutable
class CustomCarouselSlider extends StatelessWidget {
  double height;
  RxInt slider1Index = 0.obs;
  final RxList<CategoryDto> categoryList;
  CategoryDto categoryDto;
  bool isCategory;

  CustomCarouselSlider({
    super.key,
    this.height = 200,
    required this.categoryList,
    required this.categoryDto,
    required this.isCategory,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return ListView(
      padding: const EdgeInsets.all(0),
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      children: [
        const SizedBox(
          height: 10,
        ),
        Obx(
          () => CarouselSlider.builder(
            itemCount: categoryList.length,
            itemBuilder: (context, index, realIndex) {
              return GestureDetector(
                onTap: () {
                  if (isCategory) {
                    AppRoute.to(
                      page: CategoriesScreen(
                        categoryDto: categoryList[index],
                      ),
                    );
                  } else {
                    AppRoute.to(
                        page: SubcategoriesScreen(
                      categoryDto: categoryList[index],
                    ));
                  }
                },
                child: Container(
                  width: width - 20,
                  decoration: BoxDecoration(
                    color: AppColors.grey300,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.grey300,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    // child: Image.file(
                    //   categoryList[index].imageDtoList?.first.fileData ?? File("path"),
                    //   width: width - 20,
                    //   fit: BoxFit.cover,
                    // ),
                    child: Stack(
                      children: [
                        AppMemoryImage(
                          data: categoryList[index].imageDtoList != null && categoryList[index].imageDtoList!.isNotEmpty ? categoryList[index].imageDtoList?.first.fileData ?? Uint8List(0) : Uint8List(0),
                          // file: categoryList[index].imageDtoList != null && categoryList[index].imageDtoList!.isNotEmpty ? categoryList[index].imageDtoList?.first.fileData ?? File("path") : File("path"),
                          width: width - 20,
                          height: width * .35, //200,
                          boxFit: BoxFit.cover,
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            height: 40,
                            padding: const EdgeInsets.all(10),
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16),
                              ),
                            ),
                            child: CustomText.heading12600(
                              text: categoryList[index].name ?? "",
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: (kIsWeb) ? width * .25 : width * .35,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.3,
              onPageChanged: (index, reason) => slider1Index.value = index,
              scrollDirection: Axis.horizontal,
              viewportFraction: (kIsWeb) ? 0.5 : 0.7,
              initialPage: 0,
              enableInfiniteScroll: true,
            ),
          ),
        ),
        // const SizedBox(height: 10),
        // Obx(
        //   () => Center(
        //     child: AnimatedSmoothIndicator(
        //       activeIndex: slider1Index.value,
        //       count: categoryList.length,
        //       effect: const ExpandingDotsEffect(
        //         dotHeight: 10,
        //         dotWidth: 10,
        //         activeDotColor: AppColors.primary,
        //         dotColor: AppColors.grey300,
        //       ),
        //     ),
        //   ),
        // ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
