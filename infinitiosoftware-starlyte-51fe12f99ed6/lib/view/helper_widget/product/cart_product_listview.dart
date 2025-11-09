import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:starlyte/view/helper_widget/product/cart_product.dart';
import 'package:starlyte/view_model/cart/cart_controller.dart';

class CartProductListview extends StatefulWidget {
  const CartProductListview({
    super.key,
  });

  @override
  State<CartProductListview> createState() => _CartProductListviewState();
}

class _CartProductListviewState extends State<CartProductListview> {
  CartController cartController = Get.put(CartController());
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        padding: const EdgeInsets.all(0),
        itemCount: cartController.cartDtoList.length,
        itemBuilder: (context, index) {
          return CartProduct(
            index: index,
          );
        },
      ),
    );
  }
}
