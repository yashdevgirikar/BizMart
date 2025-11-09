import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/app_confirm_diallog/app_confirm_diallog.dart';
import 'package:starlyte/view/helper_widget/product/product_banner.dart';
import 'package:starlyte/view/helper_widget/product/product_list_view.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/favourite/favourite_controller.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  late Future<dynamic> getFavourite;
  FavouriteController favouriteController = Get.put(FavouriteController());
  AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
    getFavourite = favouriteController.getFavourite(
      userId: authController.loginResponseDto.userDto?.userId ?? "",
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
              title: "Favorites",
              // icon: Icons.help_outline_sharp,
              isBackButton: false,
              onTap: () {},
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
                  future: getFavourite,
                  builder: (context, snapshot) {
                    final bool result = snapshot.connectionState == ConnectionState.done;
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Skeletonizer(
                        enabled: true,
                        child: ListView(
                          shrinkWrap: true,
                          physics: const ScrollPhysics(),
                          padding: const EdgeInsets.only(top: 10),
                          children: [
                            ProductBanner(productDto: ProductDto()),
                            ProductBanner(productDto: ProductDto()),
                            ProductBanner(productDto: ProductDto()),
                            ProductBanner(productDto: ProductDto()),
                            ProductBanner(productDto: ProductDto()),
                            ProductBanner(productDto: ProductDto()),
                            ProductBanner(productDto: ProductDto()),
                          ],
                        ),
                      );
                    } else if (favouriteController.favouriteResponseDto.favouriteDtoList == null || favouriteController.favouriteResponseDto.favouriteDtoList!.isEmpty) {
                      return SizedBox(
                        child: Center(
                          child: CustomText.heading12500(
                            text: "Product not found",
                            color: AppColors.black,
                          ),
                        ),
                      );
                    } else if (result) {
                      List<ProductDto> productDtoList = (favouriteController.favouriteResponseDto.favouriteDtoList?.map((e) => e.productDto).whereType<ProductDto>().toList() ?? []);
                      return ListView(
                        padding: const EdgeInsets.all(0),
                        physics: const ScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const ScrollPhysics(),
                            padding: const EdgeInsets.all(0),
                            itemCount: productDtoList.length,
                            itemBuilder: (context, index) {
                              return ProductBanner(
                                productDto: productDtoList[index],
                                onPressed: () {
                                  AppConfirmDiallog.showAppConfirmDiallog(
                                    context,
                                    ok: () async {
                                      await Get.put(FavouriteController())
                                          .deleteFavourite(
                                        favouriteId: favouriteController.favouriteResponseDto.favouriteDtoList?[index].favouriteId ?? "",
                                      )
                                          .then((value) {
                                        if (value) {
                                          AppRoute.back();
                                          Utils.toastMassage("Removed Favourite");
                                          getFavourite = favouriteController.getFavourite(
                                            userId: authController.loginResponseDto.userDto?.userId ?? "",
                                          );
                                          setState(() {});
                                        }
                                      });
                                    },
                                    cancel: () {},
                                    title: "Remove from Favourites",
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      );
                    }
                    return SizedBox();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
