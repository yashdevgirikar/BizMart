import 'dart:developer';

import 'package:get/get.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';

class SearchController extends GetxController {

  
  Future<bool> getSearchedProducts({
    required String search,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {};
    String api = ApiKeys.getRandomProducts;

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
      log('Product error: $error');
      return false;
    });

    return result;
  }
}
