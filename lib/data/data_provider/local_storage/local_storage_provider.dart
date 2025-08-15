
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorageProvider {
  const LocalStorageProvider({
    required this.secureStorage,
  });

  final FlutterSecureStorage secureStorage;

  Future<void> setString({
    required String key,
    required String value,
  }) async {
    await secureStorage.write(key: key, value: value);
  }

  Future<String?> getString({
    required String key,
    String? defaultValue,
  }) async {
    final String? value = await secureStorage.read(key: key);
    return value ?? defaultValue;
  }

  Future<void> clearStorage() async {
    await secureStorage.deleteAll();
  }

  static const String masterPasswordKey = 'masterPassword';
}