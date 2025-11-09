import 'package:starlyte/model/cart/cart_model_dto.dart';
import 'package:starlyte/model/product/product_dto.dart';

class CartDto {
  final String? cartId;
  final String? userId;
  final ProductDto? productDto;
  final List<CartModelDto>? models;
  final int? totalQuantity;

  CartDto({
    this.cartId,
    this.userId,
    this.productDto,
    this.models,
    this.totalQuantity,
  });

  factory CartDto.fromJson(Map<String, dynamic> json) {
    return CartDto(
      cartId: json['cartId'] as String?,
      userId: json['userId'] as String?,
      productDto: json['productDto'] != null ? ProductDto.fromJson(json['productDto']) : null,
      models: (json['models'] as List<dynamic>?)?.map((e) => CartModelDto.fromJson(e as Map<String, dynamic>)).toList(),
      totalQuantity: json['totalQuantity'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cartId': cartId,
      'userId': userId,
      'productDto': productDto?.toJson(),
      'models': models?.map((e) => e.toJson()).toList(),
      'totalQuantity': totalQuantity,
    };
  }
}
