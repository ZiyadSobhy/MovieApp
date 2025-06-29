/// message : "Password updated successfully"

class ResetPasswordResponse {
  ResetPasswordResponse({this.statusCode, this.message});

  ResetPasswordResponse.fromJson(dynamic json) {
    message = json['message'];
    statusCode = json['statusCode'];
  }

  String? message;
  String? statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    map['statusCode'] = statusCode;
    return map;
  }
}
