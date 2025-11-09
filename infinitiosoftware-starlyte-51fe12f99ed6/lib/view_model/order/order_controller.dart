import 'dart:developer';

import 'package:get/get.dart';
import 'package:starlyte/model/address/address_dto.dart';
import 'package:starlyte/model/order/order_response_dto.dart';
import 'package:starlyte/model/ship_rocket/pickup_location_dto.dart';
import 'package:starlyte/model/ship_rocket/serviceability_response_dto.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';

class OrderController extends GetxController {
  Rxn<AddressDto> selectedAddress = Rxn<AddressDto>();
  // OrderResponseDto userOrder = OrderResponseDto();
  // OrderResponseDto sellerOrder = OrderResponseDto();
  AuthController authController = Get.put(AuthController());
  PickupAddressResponseDto pickupAddressResponseDto = PickupAddressResponseDto();
  ServiceabilityResponseDto? serviceabilityResponseDto;
  String? shipRocketToken;

  late Future<OrderResponseDto?> getSellerOrders;
  late Future<OrderResponseDto?> getUserOrders;

  Future<OrderResponseDto?> getOrderByUser({
    String? userId,
    required int page,
    required String orderStatus,
    int size = 10,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"userId": userId, "orderStatus": orderStatus, "page": page, "size": size};
    String api = ApiKeys.getUserOrder;

    OrderResponseDto? result = await baseApi
        .postParamApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        // userOrder = OrderResponseDto.fromJson(response);
        return OrderResponseDto.fromJson(response);
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return null;
      }
    }).catchError((error) {
      log('Order error: $error');
      return null;
    });

    return result;
  }

  Future<bool> createOrder({
    required String userId,
    required String addressId,
    required String sellerId,
    required List<String> cartIds,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"userId": userId, "sellerId": sellerId, "addressId": addressId, "cartIdList": cartIds};
    String api = ApiKeys.createOrder;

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

  Future<OrderResponseDto?> getOrderBySeller({
    String? userId,
    required int page,
    required String orderStatus,
    int size = 10,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"userId": userId, "orderStatus": orderStatus, "page": page, "size": size};
    String api = ApiKeys.getSellerOrder;

    OrderResponseDto? result = await baseApi
        .postParamApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        // sellerOrder = OrderResponseDto.fromJson(response);
        return OrderResponseDto.fromJson(response);
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return null;
      }
    }).catchError((error) {
      log('Order error: $error');
      return null;
    });

    return result;
  }

  Future<OrderResponseDto?> getOrderById({
    String? orderId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"orderId": orderId};
    String api = ApiKeys.getOrderById;

    OrderResponseDto? result = await baseApi
        .postParamApi(
      api: api,
      accessToken: 'accesstoken',
      request: request,
    )
        .then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        // sellerOrder = OrderResponseDto.fromJson(response);
        return OrderResponseDto.fromJson(response);
      } else {
        // Utils.toastMassage(response['status']?['message'] ?? 'Failed to get Categories');
        return null;
      }
    }).catchError((error) {
      log('Order error: $error');
      return null;
    });

    return result;
  }

  Future<bool> createShipRocketOrder({
    required String orderId,
    required String pickupAddress,
    required String courierId,
    required int height,
    required int length,
    required int breadth,
    required double weight,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"order_id": orderId, "pickup_location": pickupAddress, "height": height, "length": length, "breadth": breadth, "weight": weight};
    String api = "${ApiKeys.createShipRocketOrder}?courier_id=$courierId";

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
        return false;
      }
    }).catchError((error) {
      log('Order error: $error');
      return false;
    });

    return result;
  }

  Future<bool> checkServiceability({
    required String pickUpPin,
    required String dropPin,
    required double weight,
    bool cod = true,
    bool qcCheck = true,
  }) async {
    NetworkApi baseApi = NetworkApi();

    // Map<String, dynamic> request = {"userId": userId, "addressId": addressId, "cartIdList": cartIds};
    String api = "${ApiKeys.checkServiceability}/?pickup_postcode=$pickUpPin&delivery_postcode=${dropPin}&cod=${cod ? 1 : 0}&weight=$weight&qc_check=${qcCheck ? 1 : 0}";

    bool result = await baseApi
        .getApi(
      api: api,
      accessToken: shipRocketToken ?? "",
    )
        .then((response) async {
      serviceabilityResponseDto = ServiceabilityResponseDto.fromJson(response);
      return true;
    }).catchError((error) {
      log('ShipRocket error: $error');
      return false;
    });

    return result;
  }

  Future<bool> getPickupAddress() async {
    NetworkApi baseApi = NetworkApi();

    // Map<String, dynamic> request = {"userId": userId, "addressId": addressId, "cartIdList": cartIds};
    String api = ApiKeys.getPickupAddress;

    bool result = await baseApi
        .getApi(
      api: api,
      accessToken: shipRocketToken ?? "",
    )
        .then((response) async {
      pickupAddressResponseDto = PickupAddressResponseDto.fromJson(response);
      return true;
    }).catchError((error) {
      log('ShipRocket error: $error');
      return false;
    });

    return result;
  }

  Future<bool> getShipRocketToken() async {
    NetworkApi baseApi = NetworkApi();

    String api = ApiKeys.getShipRocketToken;

    bool result = await baseApi.postApi(
      api: api,
      accessToken: 'access-token',
      request: {},
    ).then((response) async {
      if (response['genericResponseDTO']?['success'] == true) {
        shipRocketToken = response['accessToken'];
        return true;
      } else {
        return false;
      }
    }).catchError((error) {
      log('ShipRocket error: $error');
      return false;
    });

    return result;
  }

  Future<bool> deleteOrderItem({
    required String orderItemId,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"orderItemId": orderItemId};
    String api = ApiKeys.deleteOrderItem;

    bool result = await baseApi
        .postParamApi(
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

  Future<bool> changeOrderStatus({
    required String orderId,
    required String status,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {"orderId": orderId, "orderStatus": status};
    String api = ApiKeys.changeOrderStatus;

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
