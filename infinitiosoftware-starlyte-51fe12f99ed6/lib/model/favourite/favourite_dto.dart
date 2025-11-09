

import 'package:starlyte/model/product/product_dto.dart';

class FavouriteDto {
  final String? favouriteId;
  final String? userId;
  final ProductDto? productDto;

  FavouriteDto({
    this.favouriteId,
    this.userId,
    this.productDto,
  });

  factory FavouriteDto.fromJson(Map<String, dynamic> json) {
    return FavouriteDto(
      favouriteId: json['favouriteId'] as String?,
      userId: json['userId'] as String?,
      productDto: json['productDto'] != null ? ProductDto.fromJson(json['productDto']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'favouriteId': favouriteId,
      'userId': userId,
      'productDto': productDto?.toJson(),
    };
  }
}
