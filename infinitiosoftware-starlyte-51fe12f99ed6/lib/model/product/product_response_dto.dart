import 'package:get/get.dart';
import 'package:starlyte/model/generic_response_dto/generic_response_dto.dart';
import 'package:starlyte/model/product/product_dto.dart';

class ProductResponseDto {
  final ProductDto? productDto;
  final RxList<ProductDto>? productDtoList;
  final GenericResponseDto? genericResponseDTO;

  final int? size;
  final int? number;
  final int? totalPages;
  final int? totalElements;

  ProductResponseDto({
    this.productDto,
    this.productDtoList,
    this.genericResponseDTO,
    this.size,
    this.number,
    this.totalElements,
    this.totalPages,
  });

  factory ProductResponseDto.fromJson(Map<String, dynamic> json) {
    return ProductResponseDto(
      productDto: json['productDto'] != null ? ProductDto.fromJson(json['productDto']) : null,
      productDtoList: json['productDtoList'] != null ? (json['productDtoList'] as List).map((e) => ProductDto.fromJson(e)).toList().obs : null,
      genericResponseDTO: json['genericResponseDTO'] != null ? GenericResponseDto.fromJson(json['genericResponseDTO']) : null,
      size: json['size'],
      number: json['number'],
      totalElements: json['totalElements'],
      totalPages: json['totalPages'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productDto': productDto?.toJson(),
      'productDtoList': productDtoList?.map((e) => e.toJson()).toList(),
      'genericResponseDTO': genericResponseDTO?.toJson(),
      'size': size,
      'number': number,
      'totalElements': totalElements,
      'totalPages': totalPages,
    };
  }
}
