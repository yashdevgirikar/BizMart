import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/view/helper_widget/product/product_card.dart';

class ProductGridView extends StatelessWidget {
  final List<ProductDto> productDtoList;
  const ProductGridView({
    super.key,
    required this.productDtoList,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width - 40;
    return GridView.builder(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      padding: const EdgeInsets.all(0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: (width <= 700) ? 2 : width ~/ 400,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        childAspectRatio: (kIsWeb) ? 0.8 : 0.6,
      ),
      itemCount: productDtoList.length,
      itemBuilder: (context, index) {
        return ProductCard(
          productDto: productDtoList[index],
        );
      },
    );
  }
}
