import 'package:shopforge_demo/common/core/utils/errors/exceptions.dart';
import 'package:shopforge_demo/common/core/utils/logger/app_logger.dart';

import 'package:shopforge_demo/common/resources/storage_resources/local_client.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheData(String key, String value);
  Future<void> clearAll();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  @override
  Future<void> cacheData(String key, String value) async {
    try {
      await LocalClient.saveString(key: key, value: value);

      Log.info('Auth data cached successfully');
    } catch (e, stackTrace) {
      Log.error('Error caching auth data', e, stackTrace);
      throw const StorageException(message: 'Failed to cache auth data');
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await LocalClient.clearAll();

      Log.info('Auth local data cleared');
    } catch (e, stackTrace) {
      Log.error('Error clearing auth local data', e, stackTrace);
      throw const StorageException(message: 'Failed to clear auth local data');
    }
  }
}
