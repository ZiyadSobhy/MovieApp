class ResetPasswordResponse {
  final String? message;
  final String? statusCode;

  ResetPasswordResponse({this.message, this.statusCode});

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ResetPasswordResponse(
      message: json['message'],
      statusCode: json['statusCode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'statusCode': statusCode,
    };
  }
}
