import 'dart:developer';

import 'package:get/get.dart';
import 'package:starlyte/model/address/address_response_dro.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';

class AddressController extends GetxController {
  AddressResponseDto addressResponseDto = AddressResponseDto();
  Future<bool> getAddressByUser({
    String? userId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    // Map<String, dynamic> request = {"productId": productId};
    String api = "${ApiKeys.getAddress}/$userId";

    bool result = await baseApi
        .getApi(
      api: api,
      accessToken: 'accesstoken',
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        addressResponseDto = AddressResponseDto.fromJson(response);
        return true;
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return false;
      }
    }).catchError((error) {
      log('Order error: $error');
      return false;
    });

    return result;
  }

  Future<bool> createAddress({
    required String userId,
    required String name,
    required String contactInfo,
    required String building,
    required String locality,
    required String city,
    required String state,
    required String country,
    required String pincode,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"name": name, "contactInfo": contactInfo, "building": building, "locality": locality, "city": city, "state": state, "country": country, "pincode": pincode, "userId": userId};
    String api = ApiKeys.createAddress;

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
      log('Order error: $error');
      return false;
    });

    return result;
  }
}
