import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:number_paginator/number_paginator.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_textfields/app_textfield.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/model/product/product_response_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/view/helper_widget/catlog_banner/catlog_banner.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/product/product_controller.dart';

class CatlogScreen extends StatefulWidget {
  const CatlogScreen({super.key});

  @override
  State<CatlogScreen> createState() => _CatlogScreenState();
}

class _CatlogScreenState extends State<CatlogScreen> {
  TextEditingController searchController = TextEditingController();
  ProductController productController = Get.put(ProductController());
  AuthController authController = Get.put(AuthController());

  FocusNode searchFocusNode = FocusNode();
  late Future<ProductResponseDto?> getProducts;

  // @override
  // void activate() {
  //   super.activate();
  //   getProducts = productController.getPagedSellerProducts(
  //     page: 0,
  //     searching: false,
  //     sellerId: authController.loginResponseDto.userDto?.userId ?? "",
  //   );
  // }

  @override
  void initState() {
    super.initState();
    getProducts = productController.getPagedSellerProducts(
      page: 0,
      searching: false,
      sellerId: authController.loginResponseDto.userDto?.userId ?? "",
    );
  }

  _search({
    required String search,
  }) async {
    getProducts = productController.getPagedSellerProducts(
      page: 0,
      searching: true,
      searchKeyword: search,
      sellerId: authController.loginResponseDto.userDto?.userId ?? "",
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
            CustomSimpleAppBar(
              title: "Catlog",
              onTap: () {},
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
                    const SizedBox(
                      height: 10,
                    ),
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
                    FutureBuilder(
                      future: getProducts,
                      builder: (context, snapshot) {
                        final bool result = snapshot.connectionState == ConnectionState.done;

                        return Skeletonizer(
                          enabled: !result,
                          child: Obx(
                            () => ListView.builder(
                              padding: const EdgeInsets.all(0),
                              physics: const ScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: result ? snapshot.data?.productDtoList?.length ?? 0.obs.value : 10.obs.value,
                              itemBuilder: (context, index) {
                                return CatlogBanner(
                                  productDto: result ? snapshot.data!.productDtoList![index] : ProductDto(),
                                  onPressed: () {},
                                );
                              },
                            ),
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
                          getProducts = productController.getPagedSellerProducts(
                            page: pageNo,
                            searching: false,
                            sellerId: authController.loginResponseDto.userDto?.userId ?? "",
                          );
                        } else {
                          getProducts = productController.getPagedSellerProducts(
                            page: pageNo,
                            searching: true,
                            searchKeyword: searchController.text.trim(),
                            sellerId: authController.loginResponseDto.userDto?.userId ?? "",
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
