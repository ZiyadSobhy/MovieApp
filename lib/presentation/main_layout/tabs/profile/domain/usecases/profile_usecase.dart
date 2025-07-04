import 'package:movie_app/presentation/main_layout/tabs/profile/data/model/ResposoneFetch.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/data/repositories/profile_repositories.dart';

class ProfileUseCase {
  final ProfileRepositories profileRepositories;

  ProfileUseCase({required this.profileRepositories});

  Future<ResposoneFetch> getProfile(String token) {
    return profileRepositories.getProfile(token);
  }

  Future<String> updateProfile({
    required String token,
    String? name,
    String? email,
    String? phone,
    int? avaterId,
  }) {
    return profileRepositories.updateProfile(token: token ,name: name,email: email,phone: phone,avaterId: avaterId);
  }
  Future<String> deleteProfile({required String token}){
    return profileRepositories.deleteProfile(token: token);
  }
}
