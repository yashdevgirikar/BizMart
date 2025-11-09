


import 'dart:developer';

import 'package:get/get.dart';
import 'package:starlyte/model/category/category_dto.dart';
import 'package:starlyte/model/category/category_response_dto.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';

class CategoryController extends GetxController{

  RxList<CategoryDto> categoryList = <CategoryDto>[].obs;
  RxList<CategoryDto> subCategoryList = <CategoryDto>[].obs;

  Future<bool> getCatogory() async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {};
    String api = ApiKeys.getParentCategory;

    bool result = await baseApi
        .postApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        CategoryResponseDto categoryResponseDto = CategoryResponseDto.fromJson(response);
        categoryList.value = categoryResponseDto.categoryDtoList ?? [];
        return true;
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return false;
      }
    }).catchError((error) {
      log('Category error: $error');
      return false;
    });

    return result;
  }

  Future<bool> getSubCatogory({required String categoryId}) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {'parentCategoryId': categoryId};
    String api = ApiKeys.getSubCategory;

    bool result = await baseApi
        .postParamApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        CategoryResponseDto categoryResponseDto = CategoryResponseDto.fromJson(response);
        subCategoryList.value = categoryResponseDto.categoryDtoList ?? [];
        return true;
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return false;
      }
    }).catchError((error) {
      log('Category error: $error');
      return false;
    });

    return result;
  }
}