import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/utils/utils.dart';
import 'package:starlyte/view/helper_widget/app_images/app_memory_image.dart';
import 'package:starlyte/view/helper_widget/app_popup_menu/app_popup_menu.dart';
import 'package:starlyte/view/product_screen/product_screen.dart';

// ignore: must_be_immutable
class CatlogBanner extends StatefulWidget {
  final ProductDto productDto;
  final IconData iconData;
  VoidCallback? onPressed;
  CatlogBanner({
    super.key,
    this.iconData = Icons.more_vert_outlined,
    this.onPressed,
    required this.productDto,
  });

  @override
  State<CatlogBanner> createState() => _CatlogBannerState();
}

class _CatlogBannerState extends State<CatlogBanner> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppRoute.to(
            page: ProductScreen(
          productDto: widget.productDto,
        ));
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          // double height = constraints.maxHeight;
          double width = constraints.maxWidth;
          return Container(
            height: 100,
            width: width,
            margin: const EdgeInsets.only(
              bottom: 10,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.grey300,
              ),
            ),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppColors.grey100,
                    border: const Border(
                      right: BorderSide(
                        color: AppColors.grey300,
                      ),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AppMemoryImage(
                      data: widget.productDto.imageDto?.fileData ?? Uint8List(0),
                      // file: productDto.imageDto?.fileData ?? File("path"),
                      //width: 150,
                      //height: 180,
                      width: 100,
                      height: 100,
                      boxFit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    width: width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomText.body10500(
                          text: "Company",
                          color: AppColors.black,
                        ),
                        CustomText.heading12600(
                          text: widget.productDto.name ?? "",
                          color: AppColors.black,
                        ),
                        CustomText.body10500(
                          text: "MRP ${Utils.formatPrice(widget.productDto.mrp.toString())}",
                          color: AppColors.black,
                        ),
                        CustomText.body10500(
                          text: "Selling Price ${Utils.formatPrice(widget.productDto.sellingPrice.toString())}",
                          color: AppColors.black,
                        ),
                      ],
                    ),
                  ),
                ),
                AppPopupMenu(
                  productDto: widget.productDto,
                ),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
