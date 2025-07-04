/// message : "Success Login"
/// data : "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4NTYyOGFkZTllMTM1YjMwYWRlNjc2MCIsImVtYWlsIjoiYW1yMkBnbWFpbC5jb20iLCJpYXQiOjE3NTEyMTA1Njl9.K10_TdnxDcU_3b5L4BMqZqU4l1Im02Qrnkb3KKdY7Pw"

class LoginResponse {
  LoginResponse({
      this.message, 
      this.data,});

  LoginResponse.fromJson(dynamic json) {
    message = json['message'];
    data = json['data'];
  }
  String? message;
  String? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    map['data'] = data;
    return map;
  }

}