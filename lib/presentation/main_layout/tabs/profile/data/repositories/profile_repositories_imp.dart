import 'package:movie_app/presentation/main_layout/tabs/profile/data/data_sources/remote/profile_remote_data_source.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/data/model/ResposoneFetch.dart';
import 'package:movie_app/presentation/main_layout/tabs/profile/data/repositories/profile_repositories.dart';

class ProfileRepositoriesImp implements ProfileRepositories {
  ProfileRemoteDataSource profileRemoteDataSource;

  ProfileRepositoriesImp({required this.profileRemoteDataSource});

  @override
  Future<ResposoneFetch> getProfile(String token) async {
    return await profileRemoteDataSource.getProfile(token);
  }

  @override
  Future<String> updateProfile({
    required String token,
    String? name,
    String? email,
    String? phone,
    int? avaterId,
  }) async {
    return await profileRemoteDataSource.updateProfile(
      token: token,
      name: name,
      email: email,
      phone: phone,
      avaterId: avaterId,
    );
  }

  @override
  Future<String> deleteProfile({required String token}) async {
    return await profileRemoteDataSource.deleteProfile(token: token);
  }
}
