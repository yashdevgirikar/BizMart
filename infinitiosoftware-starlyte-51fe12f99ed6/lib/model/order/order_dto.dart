import 'package:starlyte/model/address/address_dto.dart';
import 'package:starlyte/model/order/order_item_dto.dart';

class OrderDto {
  final String? orderId;
  final String? userId;
  final int? totalQuantity;
  final double? totalAmount;

  /// newly added fields
  final String? orderStatus;
  final String? paymentMethod;
  final double? deliveryCharges;
  final double? subAmount;

  final AddressDto? addressDto;
  final List<OrderItemDto>? items;

  OrderDto({
    this.orderId,
    this.userId,
    this.totalQuantity,
    this.totalAmount,
    this.orderStatus,
    this.paymentMethod,
    this.deliveryCharges,
    this.subAmount,
    this.addressDto,
    this.items,
  });

  factory OrderDto.fromJson(Map<String, dynamic> json) {
    return OrderDto(
      orderId: json['orderId'] as String?,
      userId: json['userId'] as String?,
      totalQuantity: json['totalQuantity'] as int?,
      totalAmount: (json['totalAmount'] as num?)?.toDouble(),
      orderStatus: json['orderStatus'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
      deliveryCharges: (json['deliveryCharges'] as num?)?.toDouble(),
      subAmount: (json['subAmount'] as num?)?.toDouble(),
      addressDto: json['addressDto'] != null ? AddressDto.fromJson(json['addressDto']) : null,
      items: (json['items'] as List<dynamic>?)?.map((e) => OrderItemDto.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'userId': userId,
      'totalQuantity': totalQuantity,
      'totalAmount': totalAmount,
      'orderStatus': orderStatus,
      'paymentMethod': paymentMethod,
      'deliveryCharges': deliveryCharges,
      'subAmount': subAmount,
      'addressDto': addressDto?.toJson(),
      'items': items?.map((e) => e.toJson()).toList(),
    };
  }
}
