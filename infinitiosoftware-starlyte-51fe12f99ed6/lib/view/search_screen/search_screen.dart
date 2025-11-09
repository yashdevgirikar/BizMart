import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:number_paginator/number_paginator.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/model/product/product_response_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/product/product_grid_view.dart';
import 'package:starlyte/view_model/product/product_controller.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();
  FocusNode searchFocusNode = FocusNode();
  ProductController productController = Get.put(ProductController());
  late Future<ProductResponseDto?> getProducts;
  @override
  void initState() {
    super.initState();
    getProducts = productController.getPagedProducts(
      page: 0,
      searching: false,
    );
  }

  _search({
    required String search,
  }) async {
    getProducts = productController.getPagedProducts(
      page: 0,
      searching: true,
      searchKeyword: search,
    );
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: AppTextfield(
                controller: searchController,
                focusNode: searchFocusNode,
                hint: "Search",
                onTap: () {},
                onFieldSubmitted: (value) async {
                  searchFocusNode.unfocus();
                  if (searchController.text.trim().isNotEmpty) {
                    await _search(search: searchController.text);
                    setState(() {});
                  } else {
                    await productController.getPagedProducts(
                      page: 0,
                      searching: false,
                    );
                    setState(() {});
                  }
                },
                suffixIcon: GestureDetector(
                  onTap: () async {
                    searchFocusNode.unfocus();
                    if (searchController.text.trim().isNotEmpty) {
                      await _search(search: searchController.text);
                      setState(() {});
                    } else {
                      await productController.getPagedProducts(
                        page: 0,
                        searching: false,
                      );
                      setState(() {});
                    }
                  },
                  child: const Icon(
                    Icons.search,
                    size: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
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
                child: ListView(
                  padding: const EdgeInsets.all(0),
                  physics: const ScrollPhysics(),
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    CustomText.heading16700(
                      text: "Searched Products",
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
                            productDtoList: result ? snapshot.data?.productDtoList ?? [] : [ProductDto(), ProductDto(), ProductDto(), ProductDto()],
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // CustomText.heading16700(
                    //   text: "Similar Products",
                    //   color: AppColors.black,
                    // ),
                    // const SizedBox(
                    //   height: 10,
                    // ),
                    // const ProductGridView(productDtoList: [],),
                    // const SizedBox(
                    //   height: 10,
                    // ),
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
                                  getProducts = productController.getPagedProducts(page: pageNo, searching: false);
                                } else {
                                  getProducts = productController.getPagedProducts(
                                    page: pageNo,
                                    searching: true,
                                    searchKeyword: searchController.text.trim(),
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
            ),
          ],
        ),
      ),
    );
  }
}
