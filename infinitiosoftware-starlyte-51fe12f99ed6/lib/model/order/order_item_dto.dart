import 'package:starlyte/model/cart/cart_model_dto.dart';
import 'package:starlyte/model/image/image_dto.dart';
import 'package:starlyte/model/product/product_dto.dart';

class OrderItemDto {
  final String? orderItemId;
  final String? productId;
  final String? productName;
  final String? productModelId;
  final String? productModelName;
  final int? quantity;
  final ProductDto? productDto;
  final double? price;

  /// newly added
  final List<CartModelDto>? cartModelDtoList;

  /// single image
  final ImageDto? imageDto;

  OrderItemDto({
    this.orderItemId,
    this.productId,
    this.productName,
    this.productModelId,
    this.productModelName,
    this.quantity,
    this.productDto,
    this.price,
    this.cartModelDtoList,
    this.imageDto,
  });

  factory OrderItemDto.fromJson(Map<String, dynamic> json) {
    return OrderItemDto(
      orderItemId: json['orderItemId'] as String?,
      productId: json['productId'] as String?,
      productName: json['productName'] as String?,
      productModelId: json['productModelId'] as String?,
      productModelName: json['productModelName'] as String?,
      quantity: json['quantity'] as int?,
      productDto: json['productDto'] != null ? ProductDto.fromJson(json['productDto']) : null,
      price: (json['price'] as num?)?.toDouble(),
      cartModelDtoList: (json['cartModelDtoList'] as List<dynamic>?)?.map((e) => CartModelDto.fromJson(e as Map<String, dynamic>)).toList(),
      imageDto: json['imageDto'] != null ? ImageDto.fromJson(json['imageDto']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderItemId': orderItemId,
      'productId': productId,
      'productName': productName,
      'productModelId': productModelId,
      'productModelName': productModelName,
      'quantity': quantity,
      'productDto': productDto?.toJson(),
      'price': price,
      'cartModelDtoList': cartModelDtoList?.map((e) => e.toJson()).toList(),
      'imageDto': imageDto?.toJson(),
    };
  }
}
