import 'package:get/get.dart';
import 'package:starlyte/model/address/address_dto.dart';
import 'package:starlyte/model/generic_response_dto/generic_response_dto.dart';

class AddressResponseDto {
  final AddressDto? addressDto;
  final RxList<AddressDto>? addressDtoList;
  final GenericResponseDto? genericResponseDTO;

  AddressResponseDto({
    this.addressDto,
    this.addressDtoList,
    this.genericResponseDTO,
  });

  factory AddressResponseDto.fromJson(Map<String, dynamic> json) {
    return AddressResponseDto(
      addressDto: json['addressDto'] != null ? AddressDto.fromJson(json['addressDto']) : null,
      addressDtoList: (json['addressDtoList'] as List<dynamic>?)?.map((e) => AddressDto.fromJson(e as Map<String, dynamic>)).toList().obs,
      genericResponseDTO: json['genericResponseDTO'] != null ? GenericResponseDto.fromJson(json['genericResponseDTO']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'addressDto': addressDto?.toJson(),
      'addressDtoList': addressDtoList?.map((e) => e.toJson()).toList(),
      'genericResponseDTO': genericResponseDTO?.toJson(),
    };
  }
}
