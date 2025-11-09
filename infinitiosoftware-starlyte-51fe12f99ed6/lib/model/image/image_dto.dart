import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:starlyte/model/generic_response_dto/generic_response_dto.dart';

class ImageDto {
  final String? imageUUID;
  final Uint8List? fileData; // byte[] -> List<int>
  final String? type;
  final String? fileName;
  final GenericResponseDto? status;

  ImageDto({
    this.imageUUID,
    this.fileData,
    this.type,
    this.fileName,
    this.status,
  });

  factory ImageDto.fromJson(Map<String, dynamic> json) {
    // File file = File('${Directory.systemTemp.path}/${json['fileName']}');
    // file.writeAsBytesSync(base64Decode(json['fileData']));

    return ImageDto(
      imageUUID: json['imageUUID'] as String?,
      fileData: base64Decode(json['fileData']),
      type: json['type'] as String?,
      fileName: json['fileName'] as String?,
      status: json['status'] != null ? GenericResponseDto.fromJson(json['status']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imageUUID': imageUUID,
      'fileData': fileData,
      'type': type,
      'fileName': fileName,
      'status': status?.toJson(),
    };
  }
}
