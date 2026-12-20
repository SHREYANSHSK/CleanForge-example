import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:shopforge_demo/common/resources/storage_resources/local_keys.dart';

/// Centralized wrapper around [FlutterSecureStorage] for sensitive credentials.
class SecureStorageClient {
  const SecureStorageClient._();

  static const String _accessTokenKey = LocalKeys.accessToken;

  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static Future<void> saveAccessToken(String accessToken) =>
      _storage.write(key: _accessTokenKey, value: accessToken);

  static Future<String> getAccessToken() async =>
      await _storage.read(key: _accessTokenKey) ?? '';

  static Future<void> clearAccessToken() =>
      _storage.delete(key: _accessTokenKey);
}
