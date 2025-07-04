/// oldPassword : "01141935341Zz@"
/// newPassword : "01141935341Zz@@"

class ResetPasswordRequest {
  ResetPasswordRequest({
      this.oldPassword, 
      this.newPassword,});

  ResetPasswordRequest.fromJson(dynamic json) {
    oldPassword = json['oldPassword'];
    newPassword = json['newPassword'];
  }
  String? oldPassword;
  String? newPassword;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['oldPassword'] = oldPassword;
    map['newPassword'] = newPassword;
    return map;
  }

}