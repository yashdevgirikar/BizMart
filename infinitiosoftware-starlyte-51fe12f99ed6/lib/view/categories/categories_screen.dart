import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/helper_widget.dart/custom_carousel_slider/custom_carousel_slider.dart';
import 'package:starlyte/model/category/category_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/product/product_grid_view.dart';
import 'package:starlyte/view_model/category/category_controller.dart';
import 'package:starlyte/view_model/product/product_controller.dart';

class CategoriesScreen extends StatefulWidget {
  final CategoryDto categoryDto;
  const CategoriesScreen({super.key, required this.categoryDto});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  CategoryController categoryController = Get.put(CategoryController());
  ProductController productController = Get.put(ProductController());
  late Future<dynamic> getProducts;
  late Future<dynamic> getSubCategories;

  @override
  void initState() {
    super.initState();
    getSubCategories = categoryController.getSubCatogory(categoryId: widget.categoryDto.id ?? "");
    getProducts = productController.getRamdomProduct(categoryId: widget.categoryDto.id);
  }

  @override
  void dispose() {
    super.dispose();
    categoryController.subCategoryList.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            const CustomSimpleAppBar(title: 'Categories'),
            const Divider(height: 1),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ListView(
                  padding: const EdgeInsets.only(top: 10),
                  physics: const ScrollPhysics(),
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    CustomText.heading16700(
                      text: "Subcategories",
                      color: AppColors.black,
                    ),
                    FutureBuilder(
                        future: getSubCategories,
                        builder: (context, snapshot) {
                          final bool result = snapshot.connectionState == ConnectionState.done;
                          if (result) {
                            return CustomCarouselSlider(
                              categoryList: categoryController.subCategoryList,
                              isCategory: false,
                              categoryDto: widget.categoryDto,
                            );
                          } else {
                            return const SizedBox();
                          }
                        }),
                    CustomText.heading16700(
                      text: "Popular In Categories",
                      color: AppColors.black,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    FutureBuilder(
                      future: getProducts,
                      builder: (context, snapshot) {
                        final bool result = snapshot.connectionState == ConnectionState.done;
                        return Skeletonizer(
                          enabled: !result,
                          child: ProductGridView(
                            productDtoList: productController.randomProductList1,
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
            )
          ],
        ),
      ),
    );
  }
}
