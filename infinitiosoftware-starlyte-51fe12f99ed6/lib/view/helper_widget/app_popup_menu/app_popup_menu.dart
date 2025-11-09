import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/view/seller_screens/add_product_screen/edit_product_screen/edit_product_screen.dart';
import 'package:starlyte/view_model/product/product_controller.dart';

class AppPopupMenu extends StatelessWidget {
  final ProductDto productDto;
  const AppPopupMenu({super.key, required this.productDto});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      color: AppColors.grey300,
      itemBuilder: (context) {
        return <PopupMenuEntry>[
          ...[
            {
              "name": "Edit",
              "onTap": () async {
                ProductController productController = Get.put(ProductController());
                await productController.getProductDetails(productId: productDto.id);
                await AppRoute.to(
                  page: EditProductScreen(
                    productDto: productController.productDetails ?? productDto,
                  ),
                );
              }
            },
            // {"name": "Change status", "onTap": () {}}
          ].map(
            (e) => PopupMenuItem(
              onTap: e["onTap"] as VoidCallback,
              child: CustomText.body10500(
                text: e["name"] as String,
                color: AppColors.black,
              ),
            ),
          ),
        ];
      },
      icon: const Icon(
        Icons.more_vert_outlined,
        size: 20,
      ),
    );
  }
}
