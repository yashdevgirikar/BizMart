import 'dart:developer';

import 'package:get/get.dart';
import 'package:starlyte/model/favourite/favourite_response_dto.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';

class FavouriteController extends GetxController {
  FavouriteResponseDto favouriteResponseDto = FavouriteResponseDto();

  Future<bool> getFavourite({
    String? userId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    // Map<String, dynamic> request = {"productId": productId};
    String api = "${ApiKeys.getFavourite}?userId=$userId";

    bool result = await baseApi
        .getApi(
      api: api,
      accessToken: 'accesstoken',
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        favouriteResponseDto = FavouriteResponseDto.fromJson(response);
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

  Future<bool> addFavourite({
    required String userId,
    required String productId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"userId": userId, "productId": productId};
    String api = ApiKeys.addToFavourite;

    bool result = await baseApi
        .postApi(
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

  Future<bool> deleteFavourite({
    required String favouriteId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"favouriteId": favouriteId};
    String api = ApiKeys.removeFavourite;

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
