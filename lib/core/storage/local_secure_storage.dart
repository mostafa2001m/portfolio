import 'package:portfolio/core/storage/secure_storage.dart';
import 'package:portfolio/core/storage/storage_item.dart';

class LocalSecureStorage {
  LocalSecureStorage(this._appSecureStorageInterface);

  static const String _themeKey = 'theme';

  late final AppSecureStorageInterface _appSecureStorageInterface;

  
  Future<String?> getTheme() async {
    return _appSecureStorageInterface.readSecureData(_themeKey);
  }

  void setTheme(String value) {
    _appSecureStorageInterface
        .writeSecureData(StorageItem(key: _themeKey, value: value));
  }
}
