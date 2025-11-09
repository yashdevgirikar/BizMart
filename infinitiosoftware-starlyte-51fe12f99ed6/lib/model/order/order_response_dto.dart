import 'package:get/get.dart';
import 'package:starlyte/model/generic_response_dto/generic_response_dto.dart';
import 'package:starlyte/model/order/order_dto.dart';

class OrderResponseDto {
  final OrderDto? orderDto;
  final RxList<OrderDto>? orderDtoList;
  final GenericResponseDto? genericResponseDto;

  /// pagination fields
  final int? size;
  final int? number;
  final int? totalElements;
  final int? totalPages;

  OrderResponseDto({
    this.orderDto,
    this.orderDtoList,
    this.genericResponseDto,
    this.size,
    this.number,
    this.totalElements,
    this.totalPages,
  });

  factory OrderResponseDto.fromJson(Map<String, dynamic> json) {
    return OrderResponseDto(
      orderDto: json['orderDto'] != null ? OrderDto.fromJson(json['orderDto']) : null,
      orderDtoList: (json['orderDtoList'] as List<dynamic>?)?.map((e) => OrderDto.fromJson(e as Map<String, dynamic>)).toList().obs,
      genericResponseDto: json['genericResponseDTO'] != null ? GenericResponseDto.fromJson(json['genericResponseDTO']) : null,
      size: json['size'] as int?,
      number: json['number'] as int?,
      totalElements: (json['totalElements'] as num?)?.toInt(),
      totalPages: json['totalPages'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderDto': orderDto?.toJson(),
      'orderDtoList': orderDtoList?.map((e) => e.toJson()).toList(),
      'genericResponseDTO': genericResponseDto?.toJson(),
      'size': size,
      'number': number,
      'totalElements': totalElements,
      'totalPages': totalPages,
    };
  }
}
