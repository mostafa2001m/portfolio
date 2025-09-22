import 'dart:async';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:portfolio/core/storage/local_secure_storage.dart';
import 'package:portfolio/core/storage/secure_storage.dart';

class Config {
  factory Config({LocalSecureStorage? localSecureStorage}) {
    _singleton._localSecureStorage ??=
        localSecureStorage ?? LocalSecureStorage(AppSecureStorageInterface());
    return _singleton;
  }

  Config._internal();

  String? _theme;

  LocalSecureStorage? _localSecureStorage;

  static final Config _singleton = Config._internal();

  Future<String?> getTheme() async {
    return _theme ??= await _getThemeFromLocalStorage();
  }

  void setTheme(String value) {
    _theme = value;
    _localSecureStorage?.setTheme(value);
  }

  Future<String?> _getThemeFromLocalStorage() async {
    return _theme = await _localSecureStorage?.getTheme();
  }
}
