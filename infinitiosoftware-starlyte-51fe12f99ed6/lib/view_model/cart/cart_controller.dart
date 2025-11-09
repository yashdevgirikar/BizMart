import 'dart:developer';

import 'package:get/get.dart';
import 'package:starlyte/model/cart/cart_dto.dart';
import 'package:starlyte/model/cart/cart_response_dto.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

class CartController extends GetxController {
  RxList<CartDto> cartDtoList = <CartDto>[].obs;
  AuthController authController = Get.put(AuthController());
  Future<bool> getCart({
    String? userId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    // Map<String, dynamic> request = {"productId": productId};
    String api = "${ApiKeys.getCart}?userId=$userId";

    bool result = await baseApi
        .getApi(
      api: api,
      accessToken: 'accesstoken',
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        CartResponseDto cartResponseDto = CartResponseDto.fromJson(response);
        cartDtoList.value = cartResponseDto.cartDtoList ?? [];
        return true;
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return false;
      }
    }).catchError((error) {
      log('Cart error: $error');
      return false;
    });

    return result;
  }

  Future<bool> addToCart({
    required String userId,
    required String productId,
    required List<Map<String, dynamic>> models,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"userId": userId, "productId": productId, "models": models};
    String api = ApiKeys.addToCart;

    bool result = await baseApi
        .postApi(
      api: api,
      accessToken: authController.loginResponseDto.accessToken ?? "",
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        return true;
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return false;
      }
    }).catchError((error) {
      log('Cart error: $error');
      return false;
    });

    return result;
  }

  Future<bool> deleteCart({
    required String cartId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"cartId": cartId};
    String api = ApiKeys.deleteCart;

    bool result = await baseApi
        .deleteParamApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        return true;
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return false;
      }
    }).catchError((error) {
      log('Favourite error: $error');
      return false;
    });

    return result;
  }
}
