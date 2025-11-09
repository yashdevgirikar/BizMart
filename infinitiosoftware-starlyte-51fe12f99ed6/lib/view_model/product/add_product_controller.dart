import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/model/product/product_response_dto.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';

class AddProductController extends GetxController {
  RxList<File> imageList = <File>[].obs;
  RxList<String> modelList = <String>[].obs;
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

  Future<bool> addPProduct({
    required String userId,
    required String name,
    required String categoryId,
    required String subCategoryId,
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
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {
      "name": name,
      "category": {
        "categoryId": categoryId,
      },
      "subcategory": {
        "categoryId": subCategoryId,
      },
      "sellingPrice": sellingPrice,
      "moq": moq,
      "modelList": models,
      "rating": 5,
      "tax": tax,
      "productSku": sku,
      "stockQuantity": quantity,
      "weightInGrams": weight,
      "visibleStatus": status,
      "description": discription,
      "sellerId": userId,
      "mrp": mrp
    };

    String api = ApiKeys.createProduct;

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

    // Map<String, dynamic> request = {"productId": productId, "images": imageList.map((i) => base64Encode(i.readAsBytesSync()))};

    String api = ApiKeys.uploadProductImage;

    bool result = await baseApi.uploadMultipart(api: api, fileParamName: "images", params: {"productId": productId}, files: imageList).then((response) async {
      // if (response['genericResponseDTO']?['success'] == true) {
      //   return true;
      // } else {
      //   // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
      //   return false;
      // }
      return response;
    }).catchError((error) {
      log('Product error: $error');
      return false;
    });

    return result;
  }
}
