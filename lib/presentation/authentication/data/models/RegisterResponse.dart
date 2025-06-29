/// message : "User created successfully"
/// data : {"email":"ziyad10@gmail.com","password":"$2b$10$I8tIShteCa2iHYjy11OA0eWj/SJIx4UeVd3iAj4ndJm/jP2ZYeVPe","name":"amr mustafa","phone":"+201141209334","avaterId":1,"_id":"68612eb618beac57f7238170","createdAt":"2025-06-29T12:16:54.661Z","updatedAt":"2025-06-29T12:16:54.661Z","__v":0}

class RegisterResponse {
  RegisterResponse({
      this.message, 
      this.data,

      this.statusCode,});

  RegisterResponse.fromJson(dynamic json) {
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    statusCode = json['statusCode'];
  }
  String? message;
  Data? data;
  String? statusCode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    map['statusCode'] = statusCode;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class Data {
  Data({
      this.email, 
      this.password, 
      this.name, 
      this.phone, 
      this.avaterId, 
      this.id, 
      this.createdAt, 
      this.updatedAt, 
      this.v,});

  Data.fromJson(dynamic json) {
    email = json['email'];
    password = json['password'];
    name = json['name'];
    phone = json['phone'];
    avaterId = json['avaterId'];
    id = json['_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    v = json['__v'];
  }
  String? email;
  String? password;
  String? name;
  String? phone;
  int? avaterId;
  String? id;
  String? createdAt;
  String? updatedAt;
  int? v;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = email;
    map['password'] = password;
    map['name'] = name;
    map['phone'] = phone;
    map['avaterId'] = avaterId;
    map['_id'] = id;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['__v'] = v;
    return map;
  }

}