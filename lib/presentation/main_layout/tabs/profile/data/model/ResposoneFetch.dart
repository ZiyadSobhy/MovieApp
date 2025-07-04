/// message : "Profile fetched successfully"
/// data : {"_id":"6866e0ab61b715a1af533888","email":"zoz10@gmail.com","password":"$2b$10$nir1WHmqRFwpPPprC4I4Q.c/7yWkYcb4ag9vRV2jrit9X35MgnAgu","name":"ziyad","phone":"+201141935341","avaterId":1,"createdAt":"2025-07-03T19:57:31.366Z","updatedAt":"2025-07-03T20:14:21.101Z","__v":0}

class ResposoneFetch {
  ResposoneFetch({
      this.message, 
      this.data,});

  ResposoneFetch.fromJson(dynamic json) {
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  String? message;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

/// _id : "6866e0ab61b715a1af533888"
/// email : "zoz10@gmail.com"
/// password : "$2b$10$nir1WHmqRFwpPPprC4I4Q.c/7yWkYcb4ag9vRV2jrit9X35MgnAgu"
/// name : "ziyad"
/// phone : "+201141935341"
/// avaterId : 1
/// createdAt : "2025-07-03T19:57:31.366Z"
/// updatedAt : "2025-07-03T20:14:21.101Z"
/// __v : 0

class Data {
  Data({
      this.id, 
      this.email, 
      this.password, 
      this.name, 
      this.phone, 
      this.avaterId, 
      this.createdAt, 
      this.updatedAt, 
      this.v,});

  Data.fromJson(dynamic json) {
    id = json['_id'];
    email = json['email'];
    password = json['password'];
    name = json['name'];
    phone = json['phone'];
    avaterId = json['avaterId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    v = json['__v'];
  }
  String? id;
  String? email;
  String? password;
  String? name;
  String? phone;
  int? avaterId;
  String? createdAt;
  String? updatedAt;
  int? v;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = id;
    map['email'] = email;
    map['password'] = password;
    map['name'] = name;
    map['phone'] = phone;
    map['avaterId'] = avaterId;
    map['createdAt'] = createdAt;
    map['updatedAt'] = updatedAt;
    map['__v'] = v;
    return map;
  }

}