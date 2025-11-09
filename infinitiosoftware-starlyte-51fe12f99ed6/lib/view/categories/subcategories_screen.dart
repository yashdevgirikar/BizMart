import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:number_paginator/number_paginator.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/model/category/category_dto.dart';
import 'package:starlyte/model/product/product_response_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/product/product_list_view.dart';
import 'package:starlyte/view_model/product/product_controller.dart';

class SubcategoriesScreen extends StatefulWidget {
  final CategoryDto categoryDto;
  const SubcategoriesScreen({super.key, required this.categoryDto});

  @override
  State<SubcategoriesScreen> createState() => _SubcategoriesScreenState();
}

class _SubcategoriesScreenState extends State<SubcategoriesScreen> {
  final TextEditingController searchController = TextEditingController();
  late Future<ProductResponseDto?> getProducts;

  final FocusNode searchFocusNode = FocusNode();
  ProductController productController = Get.put(ProductController());

  @override
  void initState() {
    super.initState();
    getProducts = productController.getPagedProducts(
      page: 0,
      searching: false,
      categoryId: widget.categoryDto.id,
    );
  }

  _search({
    required String search,
  }) async {
    getProducts = productController.getPagedProducts(
      page: 0,
      searching: true,
      searchKeyword: search,
      categoryId: widget.categoryDto.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            const CustomSimpleAppBar(title: 'Subcategories'),
            const Divider(height: 1),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ListView(
                  padding: const EdgeInsets.only(top: 10),
                  physics: const ScrollPhysics(),
                  children: [
                    AppTextfield(
                      controller: searchController,
                      focusNode: searchFocusNode,
                      hint: "Search",
                      onTap: () {},
                      onFieldSubmitted: (value) async {
                        if (searchController.text.trim().isNotEmpty) {
                          await _search(search: searchController.text.trim());
                          setState(() {});
                        }
                      },
                      suffixIcon: GestureDetector(
                        onTap: () async {
                          searchFocusNode.unfocus();
                          if (searchController.text.trim().isNotEmpty) {
                            await _search(search: searchController.text.trim());
                            setState(() {});
                          }
                        },
                        child: const Icon(
                          Icons.search,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // const ProductListView(
                    //   productDtoList: [],
                    // ),
                    FutureBuilder(
                      future: getProducts,
                      builder: (context, snapshot) {
                        final bool result = snapshot.connectionState == ConnectionState.done;
                        return Skeletonizer(
                          enabled: !result,
                          child: ProductListView(
                            productDtoList: snapshot.data?.productDtoList ?? [],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            FutureBuilder(
              future: getProducts,
              builder: (context, snapshot) {
                final bool result = snapshot.connectionState == ConnectionState.done;

                if (result && snapshot.data?.totalPages != null) {
                  if (snapshot.data!.totalPages! >= 2) {
                    return NumberPaginator(
                      initialPage: snapshot.data?.number ?? 0,
                      numberPages: snapshot.data?.totalPages ?? 1,
                      onPageChange: (pageNo) async {
                        if (searchController.text.trim().isEmpty) {
                          getProducts = productController.getPagedProducts(
                            page: pageNo,
                            searching: false,
                            categoryId: widget.categoryDto.id,
                          );
                        } else {
                          getProducts = productController.getPagedProducts(
                            page: pageNo,
                            searching: true,
                            searchKeyword: searchController.text.trim(),
                            categoryId: widget.categoryDto.id,
                          );
                        }
                        setState(() {});
                      },
                    );
                  }
                }
                return SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}
