

import 'package:starlyte/model/cart/cart_dto.dart';
import 'package:starlyte/model/generic_response_dto/generic_response_dto.dart';

class CartResponseDto {
  final CartDto? cartDto;
  final List<CartDto>? cartDtoList;
  final GenericResponseDto? genericResponseDTO;

  CartResponseDto({
    this.cartDto,
    this.cartDtoList,
    this.genericResponseDTO,
  });

  factory CartResponseDto.fromJson(Map<String, dynamic> json) {
    return CartResponseDto(
      cartDto: json['cartDto'] != null ? CartDto.fromJson(json['cartDto']) : null,
      cartDtoList: (json['cartDtoList'] as List<dynamic>?)?.map((e) => CartDto.fromJson(e as Map<String, dynamic>)).toList(),
      genericResponseDTO: json['genericResponseDTO'] != null ? GenericResponseDto.fromJson(json['genericResponseDTO']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cartDto': cartDto?.toJson(),
      'cartDtoList': cartDtoList?.map((e) => e.toJson()).toList(),
      'genericResponseDTO': genericResponseDTO?.toJson(),
    };
  }
}
