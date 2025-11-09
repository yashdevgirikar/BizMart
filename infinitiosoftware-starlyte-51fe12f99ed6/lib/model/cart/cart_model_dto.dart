

class CartModelDto {
  final String? cartModelId;
  final String? productModelId;
  final String? productModelName;
  final int? quantity;

  CartModelDto({
    this.cartModelId,
    this.productModelId,
    this.productModelName,
    this.quantity,
  });

  factory CartModelDto.fromJson(Map<String, dynamic> json) {
    return CartModelDto(
      cartModelId: json['cartModelId'] as String?,
      productModelId: json['productModelId'] as String?,
      productModelName: json['productModelName'] as String?,
      quantity: json['quantity'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cartModelId': cartModelId,
      'productModelId': productModelId,
      'productModelName': productModelName,
      'quantity': quantity,
    };
  }
}
