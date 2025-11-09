import 'package:starlyte/model/category/category_dto.dart';
import 'package:starlyte/model/image/image_dto.dart';
import 'package:starlyte/model/product/model_dto.dart';

// class ProductDto {
//   final String? id;
//   final String? name;
//   final String? sellerId;
//   final CategoryDto? category;
//   final CategoryDto? subcategory;
//   final List<String>? imageUrls;
//   final double? sellingPrice; // BigDecimal -> double
//   final double? mrp; // BigDecimal -> double
//   final int? moq;
//   final List<ModelDto>? modelList;
//   final double? rating;
//   final ImageDto? imageDto;
//   final List<ImageDto>? imageDtoList;

//   ProductDto({
//     this.id,
//     this.name,
//     this.sellerId,
//     this.category,
//     this.subcategory,
//     this.imageUrls,
//     this.sellingPrice,
//     this.mrp,
//     this.moq,
//     this.modelList,
//     this.rating,
//     this.imageDto,
//     this.imageDtoList,
//   });

//   factory ProductDto.fromJson(Map<String, dynamic> json) {
//     return ProductDto(
//       id: json['id'] as String?,
//       name: json['name'] as String?,
//       sellerId: json['sellerId'] as String?,
//       category: json['category'] != null ? CategoryDto.fromJson(json['category']) : null,
//       subcategory: json['subcategory'] != null ? CategoryDto.fromJson(json['subcategory']) : null,
//       imageUrls: (json['imageUrls'] as List<dynamic>?)?.map((e) => e as String).toList(),
//       sellingPrice: (json['sellingPrice'] as num?)?.toDouble(),
//       mrp: (json['mrp'] as num?)?.toDouble(),
//       moq: json['moq'] as int?,
//       modelList: (json['modelList'] as List<dynamic>?)?.map((e) => ModelDto.fromJson(e as Map<String, dynamic>)).toList(),
//       rating: (json['rating'] as num?)?.toDouble(),
//       imageDto: json['imageDto'] != null ? ImageDto.fromJson(json['imageDto']) : null,
//       imageDtoList: (json['imageDtoList'] as List<dynamic>?)?.map((e) => ImageDto.fromJson(e as Map<String, dynamic>)).toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'sellerId': sellerId,
//       'category': category?.toJson(),
//       'subcategory': subcategory?.toJson(),
//       'imageUrls': imageUrls,
//       'sellingPrice': sellingPrice,
//       'mrp': mrp,
//       'moq': moq,
//       'modelList': modelList?.map((e) => e.toJson()).toList(),
//       'rating': rating,
//       'imageDto': imageDto?.toJson(),
//       'imageDtoList': imageDtoList?.map((e) => e.toJson()).toList(),
//     };
//   }
// }



class ProductDto {
  final String? id;
  final String? name;
  final String? sellerId;
  final CategoryDto? category;
  final CategoryDto? subcategory;

  final String? categoryId;
  final String? subCategoryId;

  final List<String>? imageUrls;
  final double? sellingPrice;
  final double? mrp;
  final int? moq;
  final List<ModelDto>? modelList;
  final double? rating;
  final ImageDto? imageDto;
  final List<ImageDto>? imageDtoList;

  final double? tax;
  final String? productSku;
  final int? stockQuantity;
  final double? weightInGrams;
  final String? visibleStatus;
  final String? description;

  ProductDto({
    this.id,
    this.name,
    this.sellerId,
    this.category,
    this.subcategory,
    this.categoryId,
    this.subCategoryId,
    this.imageUrls,
    this.sellingPrice,
    this.mrp,
    this.moq,
    this.modelList,
    this.rating,
    this.imageDto,
    this.imageDtoList,
    this.tax,
    this.productSku,
    this.stockQuantity,
    this.weightInGrams,
    this.visibleStatus,
    this.description,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: json['id'] as String?,
      name: json['name'] as String?,
      sellerId: json['sellerId'] as String?,
      category: json['category'] != null ? CategoryDto.fromJson(json['category']) : null,
      subcategory: json['subcategory'] != null ? CategoryDto.fromJson(json['subcategory']) : null,
      categoryId: json['categoryId'] as String?,
      subCategoryId: json['subCategoryId'] as String?,
      imageUrls: (json['imageUrls'] as List<dynamic>?)?.map((e) => e as String).toList(),
      sellingPrice: (json['sellingPrice'] as num?)?.toDouble(),
      mrp: (json['mrp'] as num?)?.toDouble(),
      moq: json['moq'] as int?,
      modelList: (json['modelList'] as List<dynamic>?)?.map((e) => ModelDto.fromJson(e as Map<String, dynamic>)).toList(),
      rating: (json['rating'] as num?)?.toDouble(),
      imageDto: json['imageDto'] != null ? ImageDto.fromJson(json['imageDto']) : null,
      imageDtoList: (json['imageDtoList'] as List<dynamic>?)?.map((e) => ImageDto.fromJson(e as Map<String, dynamic>)).toList(),
      tax: (json['tax'] as num?)?.toDouble(),
      productSku: json['productSku'] as String?,
      stockQuantity: json['stockQuantity'] as int?,
      weightInGrams: (json['weightInGrams'] as num?)?.toDouble(),
      visibleStatus: json['visibleStatus'] as String?,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'sellerId': sellerId,
      'category': category?.toJson(),
      'subcategory': subcategory?.toJson(),
      'categoryId': categoryId,
      'subCategoryId': subCategoryId,
      'imageUrls': imageUrls,
      'sellingPrice': sellingPrice,
      'mrp': mrp,
      'moq': moq,
      'modelList': modelList?.map((e) => e.toJson()).toList(),
      'rating': rating,
      'imageDto': imageDto?.toJson(),
      'imageDtoList': imageDtoList?.map((e) => e.toJson()).toList(),
      'tax': tax,
      'productSku': productSku,
      'stockQuantity': stockQuantity,
      'weightInGrams': weightInGrams,
      'visibleStatus': visibleStatus,
      'description': description,
    };
  }
}
