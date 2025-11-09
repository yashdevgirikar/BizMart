
import 'package:starlyte/model/generic_response_dto/generic_response_dto.dart';
import 'package:starlyte/model/user/user_dto.dart';


class LoginResponseDto {
  final UserDto? userDto;
  final String? accessToken;
  final String? refreshToken;
  final GenericResponseDto? genericResponseDTO;

  LoginResponseDto({
    this.userDto,
    this.accessToken,
    this.refreshToken,
    this.genericResponseDTO,
  });

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) {
    return LoginResponseDto(
      userDto: json['userDto'] != null ? UserDto.fromJson(json['userDto']) : null,
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      genericResponseDTO: json['genericResponseDTO'] != null ? GenericResponseDto.fromJson(json['genericResponseDTO']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userDto': userDto?.toJson(),
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'genericResponseDTO': genericResponseDTO?.toJson(),
    };
  }
}
