import 'package:flutter/material.dart';

class ModelDto {
  final String? id;
  final String? name;
  final TextEditingController count = TextEditingController();

  ModelDto({
    this.id,
    this.name,
  });

  factory ModelDto.fromJson(Map<String, dynamic> json) {
    return ModelDto(
      id: json['id'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}
