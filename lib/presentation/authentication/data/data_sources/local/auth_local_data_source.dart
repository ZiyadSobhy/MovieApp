abstract class AuthLocalDataStore {
  Future<void> saveToken(String token);

  Future<String> getToken();
}
