import 'dart:developer';

import 'package:get/get.dart';
import 'package:starlyte/model/product/product_dto.dart';
import 'package:starlyte/model/product/product_response_dto.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';

class ProductController extends GetxController {
  RxList<ProductDto> randomProductList = <ProductDto>[].obs;
  RxList<ProductDto> randomProductList1 = <ProductDto>[].obs;
  ProductResponseDto pagedCatlogProduct = ProductResponseDto();
  ProductDto? productDetails;
  Future<bool> getRamdomProduct({
    String? categoryId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"categoryId": categoryId};
    String api = ApiKeys.getRandomProducts;

    bool result = await baseApi
        .postApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        ProductResponseDto productResponseDto = ProductResponseDto.fromJson(response);
        if(categoryId != null){
          randomProductList1.value = productResponseDto.productDtoList ?? [];
        }
        else {
          randomProductList.value = productResponseDto.productDtoList ?? [];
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

  Future<ProductResponseDto?> getPagedProducts({
    required int page,
    int size = 10,
    String? searchKeyword,
    String? categoryId,
    String sortBy = "lastModifiedDate",
    String direction = "asc",
    required bool searching,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"page": page, "size": size, "searchKeyword": searchKeyword, "searching": searching, "categoryId": categoryId, "sortBy": sortBy, "direction": direction};
    String api = ApiKeys.getPagedProducts;

    ProductResponseDto? result = await baseApi
        .postApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        // pagedProduct = ProductResponseDto.fromJson(response);
        return ProductResponseDto.fromJson(response);
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return null;
      }
    }).catchError((error) {
      log('Product error: $error');
      return null;
    });

    return result;
  }

  Future<ProductResponseDto?> getPagedSellerProducts({
    required int page,
    int size = 10,
    String? searchKeyword,
    String? categoryId,
    String sortBy = "lastModifiedDate",
    String direction = "asc",
    required String sellerId,
    required bool searching,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"page": page, "size": size, "searchKeyword": searchKeyword, "searching": searching, "categoryId": categoryId, "sortBy": sortBy, "direction": direction, "sellerId": sellerId};
    String api = ApiKeys.getPagedSellerProducts;

    ProductResponseDto? result = await baseApi
        .postApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        // pagedProduct = ProductResponseDto.fromJson(response);
        return ProductResponseDto.fromJson(response);
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return null;
      }
    }).catchError((error) {
      log('Product error: $error');
      return null;
    });

    return result;
  }

  Future<bool> getProductDetails({
    String? productId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    // Map<String, dynamic> request = {"productId": productId};
    String api = "${ApiKeys.getProductDetails}?productId=$productId";

    bool result = await baseApi
        .getApi(
      api: api,
      accessToken: 'accesstoken',
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        ProductResponseDto productResponseDto = ProductResponseDto.fromJson(response);
        productDetails = productResponseDto.productDto;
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
}
