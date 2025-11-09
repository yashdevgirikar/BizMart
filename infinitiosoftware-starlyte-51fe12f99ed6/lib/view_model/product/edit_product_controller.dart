import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/model/image/image_dto.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/model/product/product_response_dto.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';

class EditProductController extends GetxController {
  RxList<ImageDto> imageList = <ImageDto>[].obs;
  RxList<Map<String, String?>> modelList = <Map<String, String?>>[].obs;
  String? selectedSellingFormat;
  String? selectedStatus;

  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController mrpController = TextEditingController();
  TextEditingController sellingPriceController = TextEditingController();
  TextEditingController taxController = TextEditingController();
  TextEditingController skuController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController modelController = TextEditingController();
  TextEditingController moqController = TextEditingController();

  Future<bool> editProduct({
    required String id,
    required String name,
    required double mrp,
    required double sellingPrice,
    required int moq,
    required double tax,
    required String sku,
    required String status,
    required String discription,
    required double weight,
    required int quantity,
    required List<Map<String, dynamic>> models,
    required List<Map<String, dynamic>> oldModels,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"id": id, "name": name, "sellingPrice": sellingPrice, "moq": moq, "modelList": models, "oldModelsToBeUpdated": oldModels, "rating": 5, "tax": tax, "productSku": sku, "stockQuantity": quantity, "weightInGrams": weight, "visibleStatus": status, "description": discription, "mrp": mrp};

    String api = ApiKeys.updateProduct;

    bool result = await baseApi
        .postApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        ProductResponseDto productResponseDto = ProductResponseDto.fromJson(response);
        if (imageList.isNotEmpty) {
          await addImages(productId: productResponseDto.productDto?.id ?? "");
        }
        return true;
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return false;
      }
    }).catchError((error) {
      log('Product error: $error');
      return false;
    });

    return result;
  }

  Future<bool> addImages({
    required String productId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    List<File> images = imageList.where((i) => i.imageUUID == null).map((i) {
      final file = File('${Directory.systemTemp.path}/${i.fileName}');
      file.writeAsBytesSync(i.fileData ?? []);
      return file;
    }).toList();

    String api = ApiKeys.uploadProductImage;

    bool result = await baseApi
        .uploadMultipart(
      api: api,
      fileParamName: "images",
      params: {"productId": productId},
      files: images,
    )
        .then((response) async {
      return response;
    }).catchError((error) {
      log('Product error: $error');
      return false;
    });

    return result;
  }

  Future<bool> deleteImageById({
    required String id,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"imageUUID": id};

    String api = ApiKeys.deleteProductImage;

    bool result = await baseApi
        .postParamApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['success'] == true) {
        ProductResponseDto productResponseDto = ProductResponseDto.fromJson(response);
        if (imageList.isNotEmpty) {
          await addImages(productId: productResponseDto.productDto?.id ?? "");
        }
        return true;
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return false;
      }
    }).catchError((error) {
      log('Product error: $error');
      return false;
    });

    return result;
  }

  updateFields({required ProductDto productDto}) {
    // Text fields
    nameController.text = productDto.name ?? "";
    descriptionController.text = productDto.description ?? ""; // if ProductDto has description later
    quantityController.text = productDto.moq?.toString() ?? "";
    mrpController.text = productDto.mrp?.toString() ?? "";
    sellingPriceController.text = productDto.sellingPrice?.toString() ?? "";
    taxController.text = productDto.tax?.toString() ?? ""; // if ProductDto has tax later
    skuController.text = productDto.productSku ?? "";
    weightController.text = productDto.weightInGrams?.toString() ?? ""; // if ProductDto has weight later
    modelController.text = ""; // if you want a single model
    moqController.text = productDto.moq?.toString() ?? "";

    // Dropdown values
    selectedSellingFormat = null; // if mapping needed
    selectedStatus = null; // if mapping needed

    // Rx Lists
    modelList.clear();
    modelList.value = productDto.modelList?.map((e) => {"id": e.id, "name": e.name}).toList() ?? [];
    imageList.clear(); // since you only have URLs, convert them if needed
    imageList.value = productDto.imageDtoList ?? [];
  }
}
