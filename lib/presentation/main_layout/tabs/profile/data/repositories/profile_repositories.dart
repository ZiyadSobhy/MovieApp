import '../model/ResposoneFetch.dart';

abstract class ProfileRepositories{
  Future<ResposoneFetch> getProfile(String token);
  Future<String> updateProfile({
    required String token,
    String? name,
    String? email,
    String? phone,
    int? avaterId,
  });
  Future<String> deleteProfile({required String token});
}