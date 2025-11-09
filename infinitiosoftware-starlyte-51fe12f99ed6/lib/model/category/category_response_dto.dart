
import 'package:starlyte/model/category/category_dto.dart';
import 'package:starlyte/model/generic_response_dto/generic_response_dto.dart';

class CategoryResponseDto {
  final CategoryDto? categoryDto;
  final List<CategoryDto>? categoryDtoList;
  final GenericResponseDto? genericResponseDTO;

  CategoryResponseDto({
    this.categoryDto,
    this.categoryDtoList,
    this.genericResponseDTO,
  });

  factory CategoryResponseDto.fromJson(Map<String, dynamic> json) {
    return CategoryResponseDto(
      categoryDto: json['categoryDto'] != null ? CategoryDto.fromJson(json['categoryDto']) : null,
      categoryDtoList: (json['categoryDtoList'] as List<dynamic>?)?.map((e) => CategoryDto.fromJson(e as Map<String, dynamic>)).toList(),
      genericResponseDTO: json['genericResponseDTO'] != null ? GenericResponseDto.fromJson(json['genericResponseDTO']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryDto': categoryDto?.toJson(),
      'categoryDtoList': categoryDtoList?.map((e) => e.toJson()).toList(),
      'genericResponseDTO': genericResponseDTO?.toJson(),
    };
  }
}
