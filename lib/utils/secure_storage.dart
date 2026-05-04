

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  // Singleton
  static final SecureStorageService _instance =
      SecureStorageService._internal();

  factory SecureStorageService() => _instance;

  SecureStorageService._internal();

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Keys
  static const _accessTokenKey = "access_token";
  static const _refreshTokenKey = "refresh_token";

  /// SAVE TOKENS
  Future<void> saveTokens({
    required String? accessToken,
  //  required String refreshToken,
  }) async {
    await _storage.write(key: _accessTokenKey, value: accessToken);
   // await _storage.write(key: _refreshTokenKey, value: refreshToken);
  }

  /// GET ACCESS TOKEN
  Future<String?> getAccessToken() async {
    return await _storage.read(key: _accessTokenKey);
  }

  /// GET REFRESH TOKEN
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }

  /// CLEAR ALL (LOGOUT)
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}