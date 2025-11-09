import 'dart:developer';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:starlyte/model/auth/login_response_dto.dart';
import 'package:starlyte/model/user/user_dto.dart';
import 'package:starlyte/repository/shared_preferences/shared_pref_field.dart';
import 'package:starlyte/resources/api_keys/api_keys.dart';
import 'package:starlyte/services/network/base_api.dart';
import 'package:starlyte/utils/utils.dart';

class AuthController extends GetxController {
  LoginResponseDto loginResponseDto = LoginResponseDto();
  Future<bool> login({
    required String username,
    required String password,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {'userName': username, 'password': password};
    String api = ApiKeys.login;

    bool result = await baseApi
        .postApi(
      accessToken: 'accessToken',
      request: request,
      api: api,
    )
        .then((response) async {
      if (response['status']?['success'] == true) {
        loginResponseDto = LoginResponseDto.fromJson(response);
        await _saveToLocal(loginResponseDto: loginResponseDto);
        return true;
      } else {
        Utils.toastMassage(response['status']?['message'] ?? 'Login failed');

        return false;
      }
    }).catchError((error) {
      log('Login error: $error');
      return false;
    });

    return result;
  }

  Future<bool> forgetPassword({
    required String mobileNo,
    required String newPassword,
    required DateTime dob,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {'mobileNumber': mobileNo, 'newPassword': newPassword, 'dob': dob.toIso8601String()};
    String api = ApiKeys.forgetPassword;

    bool result = await baseApi
        .postApi(
      accessToken: 'accessToken',
      request: request,
      api: api,
    )
        .then((response) async {
      if (response['status']?['success'] == true) {
        return true;
      } else {
        Utils.toastMassage(response['status']?['message'] ?? 'Password Change failed');

        return false;
      }
    }).catchError((error) {
      log('Forgot Password error: $error');
      return false;
    });

    return result;
  }

  Future<bool> forgetPasswordByEmail({
    required String email,
  }) async {
    NetworkApi baseApi = NetworkApi();

    Map<String, dynamic> request = {'email': email};
    String api = ApiKeys.forgetPasswordByEmail;

    bool result = await baseApi
        .postParamApi(
      accessToken: 'accessToken',
      request: request,
      api: api,
    )
        .then((response) async {
      if (response['success'] == true) {
        return true;
      } else {
        Utils.toastMassage(response['message'] ?? 'Unable to send email');

        return false;
      }
    }).catchError((error) {
      log('Forgot Password error: $error');
      return false;
    });

    return result;
  }

  _saveToLocal({required LoginResponseDto loginResponseDto}) async {
    if (loginResponseDto.userDto == null) return;

    UserDto userDto = loginResponseDto.userDto!;

    String role = userDto.roles != null && userDto.roles!.isNotEmpty ? userDto.roles!.first : "";
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString(SharedPrefField.accessToken, loginResponseDto.accessToken ?? "");
    pref.setString(SharedPrefField.userId, userDto.userId ?? "");
    pref.setString(SharedPrefField.firstName, userDto.firstName ?? "");
    pref.setString(SharedPrefField.lastName, userDto.lastName ?? "");
    pref.setString(SharedPrefField.userName, userDto.userName ?? "");
    pref.setString(SharedPrefField.userPassword, userDto.password ?? "");
    pref.setString(SharedPrefField.userEmail, userDto.email ?? "");
    pref.setString(SharedPrefField.userPhoneNumber, userDto.mobileNumber ?? "");
    pref.setString(SharedPrefField.dob, userDto.dob?.toIso8601String() ?? "");
    pref.setString(SharedPrefField.gender, userDto.gender ?? "");
    pref.setString(SharedPrefField.role, role);
    pref.setBool(SharedPrefField.isLoggedIn, true);
  }

  Future<bool> isLogedIn() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    bool? result = pref.getBool(SharedPrefField.isLoggedIn);
    if (loginResponseDto.userDto != null && result == true) {
      return true;
    }
    if (result == true) {
      DateTime? date;
      try {
        date = pref.getString(SharedPrefField.userId) != null ? DateTime.parse(pref.getString(SharedPrefField.userId)!) : DateTime(2000);
      } catch (_) {}
      UserDto userDto = UserDto(
        userId: pref.getString(SharedPrefField.userId),
        firstName: pref.getString(SharedPrefField.firstName),
        lastName: pref.getString(SharedPrefField.lastName),
        userName: pref.getString(SharedPrefField.userName),
        password: pref.getString(SharedPrefField.userPassword),
        email: pref.getString(SharedPrefField.userEmail),
        mobileNumber: pref.getString(SharedPrefField.userPhoneNumber),
        dob: date,
        gender: pref.getString(SharedPrefField.gender),
        roles: {pref.getString(SharedPrefField.role) ?? "BUYER"},
      );

      LoginResponseDto loginResponseDto = LoginResponseDto(
        userDto: userDto,
        accessToken: pref.getString(SharedPrefField.accessToken),
      );
      this.loginResponseDto = loginResponseDto;
      return true;
    }
    return false;
  }

  Future<bool> signup({
    required String firstName,
    required String lastName,
    required String username,
    required String mobileNo,
    required String email,
    required String password,
    required String gender,
    required String dob,
  }) async {
    NetworkApi baseApi = NetworkApi();
    List<String> roles = ["BUYER"];

    Map<String, dynamic> request = {'firstName': firstName, 'lastName': lastName, 'userName': username, 'password': password, 'mobileNumber': mobileNo, 'email': email, 'gender': gender, 'dob': dob, 'roles': roles};
    String api = ApiKeys.signup;

    bool result = await baseApi
        .postApi(
      accessToken: 'accessToken',
      request: request,
      api: api,
    )
        .then((response) {
      if (response['status']?['success'] == true) {
        return true;
      } else {
        Utils.toastMassage(response['status']?['message'] ?? 'Signup failed');
        return false;
      }
    }).catchError((error) {
      log('Login error: $error');
      return false;
    });

    return result;
  }
}
