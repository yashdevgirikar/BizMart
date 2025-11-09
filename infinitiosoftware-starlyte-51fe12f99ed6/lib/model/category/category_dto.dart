
import 'package:starlyte/model/image/image_dto.dart';

class CategoryDto {
  final String? id;
  final String? name;
  final String? imageUrl;
  final String? parentId;
  final String? hsnCode;
  final String? userId;
  final String? categoryId;
  final List<ImageDto>? imageDtoList;

  CategoryDto({
    this.id,
    this.name,
    this.imageUrl,
    this.parentId,
    this.hsnCode,
    this.userId,
    this.categoryId,
    this.imageDtoList,
  });

  factory CategoryDto.fromJson(Map<String, dynamic> json) {
    return CategoryDto(
      id: json['id'] as String?,
      name: json['name'] as String?,
      imageUrl: json['imageUrl'] as String?,
      parentId: json['parentId'] as String?,
      hsnCode: json['hsnCode'] as String?,
      userId: json['userId'] as String?,
      categoryId: json['categoryId'] as String?,
      imageDtoList: (json['imageDtoList'] as List<dynamic>?)?.map((e) => ImageDto.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'parentId': parentId,
      'hsnCode': hsnCode,
      'userId': userId,
      'categoryId': categoryId,
      'imageDtoList': imageDtoList?.map((e) => e.toJson()).toList(),
    };
  }
}
