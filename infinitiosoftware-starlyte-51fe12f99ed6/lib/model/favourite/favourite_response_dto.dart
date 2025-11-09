

import 'package:starlyte/model/favourite/favourite_dto.dart';
import 'package:starlyte/model/generic_response_dto/generic_response_dto.dart';

class FavouriteResponseDto {
  final FavouriteDto? favouriteDto;
  final List<FavouriteDto>? favouriteDtoList;
  final GenericResponseDto? genericResponseDto;

  FavouriteResponseDto({
    this.favouriteDto,
    this.favouriteDtoList,
    this.genericResponseDto,
  });

  factory FavouriteResponseDto.fromJson(Map<String, dynamic> json) {
    return FavouriteResponseDto(
      favouriteDto: json['favouriteDto'] != null ? FavouriteDto.fromJson(json['favouriteDto']) : null,
      favouriteDtoList: (json['favouriteDtoList'] as List<dynamic>?)?.map((e) => FavouriteDto.fromJson(e as Map<String, dynamic>)).toList(),
      genericResponseDto: json['genericResponseDTO'] != null ? GenericResponseDto.fromJson(json['genericResponseDTO']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'favouriteDto': favouriteDto?.toJson(),
      'favouriteDtoList': favouriteDtoList?.map((e) => e.toJson()).toList(),
      'genericResponseDTO': genericResponseDto?.toJson(),
    };
  }
}
