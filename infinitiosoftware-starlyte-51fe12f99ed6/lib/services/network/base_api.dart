import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:starlyte/resource/app_strings/app_strings.dart';
import 'package:starlyte/services/exception/app_exception.dart';

abstract class BaseApi {
  Future<Map<String, dynamic>> getApi({
    required String accessToken,
    required String api,
  });

  Future<Map<String, dynamic>> postApi({
    required String accessToken,
    required Map<String, dynamic> request,
    required String api,
  });

  Future<Map<String, dynamic>> postParamApi({
    required String accessToken,
    required Map<String, dynamic> request,
    required String api,
  });

  Future<Map<String, dynamic>> putApi({
    required Map<String, String> headers,
    required Map<String, dynamic> request,
    required String api,
  });

  Future<Map<String, dynamic>> deleteApi({
    required String accessToken,
    required Map<String, dynamic> request,
    required String api,
  });

  Future<Map<String, dynamic>> deleteParamApi({
    required String accessToken,
    required Map<String, dynamic> request,
    required String api,
  });

  Future<Map<String, dynamic>> httpCodeErrorHandler(
    http.Response response,
  );
}

/////////////////////////////////////////////////////////impplementation////////////////////////////////////////////////////

class NetworkApi extends BaseApi {
  @override
  Future<Map<String, dynamic>> getApi({
    required String accessToken,
    required String api,
  }) async {
    http.Response response;
    Uri url;

    url = Uri.parse(api);
    Map<String, String> headers = {'Authorization': 'Bearer $accessToken'};

    try {
      response = await http
          .get(
            url,
            headers: headers,
          )
          .timeout(
            const Duration(seconds: 60),
          );
    } on SocketException {
      throw const AppNoInternetException(AppStrings.noInternetConnection);
    } on TimeoutException {
      throw const AppTimeoutException(AppStrings.requestTimeOut);
    } catch (_) {
      throw const AppUnknownException(AppStrings.somethingWentWrong);
    }
    return httpCodeErrorHandler(response);
  }

  @override
  Future<Map<String, dynamic>> deleteApi({
    required String accessToken,
    required Map<String, dynamic> request,
    required String api,
  }) async {
    http.Response response;
    Uri url;
    Map<String, String> headers;
    headers = {'Content-Type': 'application/json', 'Authorization': 'Bearer $accessToken'};

    url = Uri.parse(api);

    try {
      response = await http
          .delete(
            url,
            headers: headers,
            body: jsonEncode(request),
          )
          .timeout(
            const Duration(seconds: 60),
          );
    } on SocketException {
      throw const AppNoInternetException(AppStrings.noInternetConnection);
    } on TimeoutException {
      throw const AppTimeoutException(AppStrings.requestTimeOut);
    } catch (_) {
      throw const AppUnknownException(AppStrings.somethingWentWrong);
    }

    return httpCodeErrorHandler(response);
  }

  @override
  Future<Map<String, dynamic>> deleteParamApi({
    required String accessToken,
    required Map<String, dynamic> request,
    required String api,
  }) async {
    http.Response response;
    Uri url;
    Map<String, String> headers;
    headers = {'Authorization': 'Bearer $accessToken', 'Content-Type': 'application/x-www-form-urlencoded'};

    url = Uri.parse(api);

    try {
      response = await http
          .delete(
            url,
            headers: headers,
            body: request,
          )
          .timeout(
            const Duration(seconds: 60),
          );
    } on SocketException {
      throw const AppNoInternetException(AppStrings.noInternetConnection);
    } on TimeoutException {
      throw const AppTimeoutException(AppStrings.requestTimeOut);
    } catch (_) {
      throw const AppUnknownException(AppStrings.somethingWentWrong);
    }

    return httpCodeErrorHandler(response);
  }

  @override
  Future<Map<String, dynamic>> postApi({
    required String accessToken,
    required Map<String, dynamic> request,
    required String api,
  }) async {
    http.Response response;
    Map<String, String> headers;
    Uri url;

    url = Uri.parse(api);
    headers = {'Content-Type': 'application/json', 'Authorization': 'Bearer $accessToken'};

    try {
      response = await http
          .post(
            url,
            headers: headers,
            body: jsonEncode(request),
          )
          .timeout(
            const Duration(seconds: 60),
          );
    } on SocketException {
      throw const AppNoInternetException(AppStrings.noInternetConnection);
    } on TimeoutException {
      throw const AppTimeoutException(AppStrings.requestTimeOut);
    } catch (e) {
      log('Post API error: $e');
      throw const AppUnknownException(AppStrings.somethingWentWrong);
    }
    log('Post API response: ${response.body}');

    return httpCodeErrorHandler(response);
  }

  @override
  Future<Map<String, dynamic>> postParamApi({
    required String accessToken,
    required Map<String, dynamic> request,
    required String api,
  }) async {
    http.Response response;
    Map<String, String> headers;
    Uri url;

    url = Uri.parse(api);
    headers = {'Authorization': 'Bearer $accessToken', 'Content-Type': 'application/x-www-form-urlencoded'};

    try {
      response = await http
          .post(
            url,
            headers: headers,
            body: request.map((key, value) => MapEntry(key, value.toString())),
          )
          .timeout(
            const Duration(seconds: 60),
          );
    } on SocketException {
      throw const AppNoInternetException(AppStrings.noInternetConnection);
    } on TimeoutException {
      throw const AppTimeoutException(AppStrings.requestTimeOut);
    } catch (e) {
      log('Post API error: $e');
      throw const AppUnknownException(AppStrings.somethingWentWrong);
    }
    log('Post API response: ${response.body}');

    return httpCodeErrorHandler(response);
  }

  @override
  Future<Map<String, dynamic>> putApi({
    required Map<String, String> headers,
    required Map<String, dynamic> request,
    required String api,
  }) async {
    http.Response response;
    Uri url;

    url = Uri.parse(api);

    try {
      response = await http
          .put(
            url,
            headers: headers,
            body: jsonEncode(request),
          )
          .timeout(
            const Duration(seconds: 60),
          );
    } on SocketException {
      throw const AppNoInternetException(AppStrings.noInternetConnection);
    } on TimeoutException {
      throw const AppTimeoutException(AppStrings.requestTimeOut);
    } catch (_) {
      throw const AppUnknownException(AppStrings.somethingWentWrong);
    }

    return httpCodeErrorHandler(response);
  }

  @override
  Future<Map<String, dynamic>> httpCodeErrorHandler(
    http.Response response,
  ) async {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 400) {
      throw const AppHttpRequestException(AppStrings.badRequest);
    } else if (response.statusCode == 401) {
      throw const AppHttpRequestException(AppStrings.unauthorized);
    } else if (response.statusCode == 403) {
      throw const AppHttpRequestException(AppStrings.forbidden);
    } else if (response.statusCode == 404) {
      throw const AppHttpRequestException(AppStrings.notFound);
    } else if (response.statusCode == 500) {
      throw const AppHttpRequestException(AppStrings.internalServerError);
    } else {
      throw const AppUnknownException(AppStrings.somethingWentWrong);
    }
  }

  Future<bool> uploadMultipart({
    required List<File> files,
    required String fileParamName,
    required Map<String, dynamic> params,
    required String api,
  }) async {
    var uri = Uri.parse(api);

    var request = http.MultipartRequest("POST", uri);

    // 🔹 Add files
    for (var f in files) {
      request.files.add(
        await http.MultipartFile.fromPath(
          fileParamName, // <-- backend field name
          f.path,
        ),
      );
    }

    // 🔹 Add list as JSON

    // params.keys.map((e) {
    //   request.fields[e] = params[e];
    // });
    request.fields["productId"] = params["productId"];

    var response = await request.send();

    if (response.statusCode == 200) {
      print("Upload success");
      print(await response.stream.bytesToString());
      return true;
    } else {
      print("Upload failed: ${response.statusCode}");
      print(await response.stream.bytesToString());
      return false;
    }
  }
}
