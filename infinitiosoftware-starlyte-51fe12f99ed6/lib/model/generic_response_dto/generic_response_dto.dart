

class GenericResponseDto {
  final String? message;
  final bool? success;

  GenericResponseDto({
    this.message,
    this.success,
  });

  factory GenericResponseDto.fromJson(Map<String, dynamic> json) {
    return GenericResponseDto(
      message: json['message'] as String?,
      success: json['success'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'success': success,
    };
  }
}
