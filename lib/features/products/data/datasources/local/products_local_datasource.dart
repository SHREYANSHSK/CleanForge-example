import 'package:shopforge_demo/common/core/utils/errors/exceptions.dart';
import 'package:shopforge_demo/common/core/utils/logger/app_logger.dart';

import 'package:shopforge_demo/common/resources/storage_resources/local_client.dart';

abstract class ProductsLocalDataSource {
  Future<void> cacheData(String key, String value);
  Future<void> clearAll();
}

class ProductsLocalDataSourceImpl implements ProductsLocalDataSource {
  @override
  Future<void> cacheData(String key, String value) async {
    try {
      await LocalClient.saveString(key: key, value: value);

      Log.info('Products data cached successfully');
    } catch (e, stackTrace) {
      Log.error('Error caching products data', e, stackTrace);
      throw const StorageException(message: 'Failed to cache products data');
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await LocalClient.clearAll();

      Log.info('Products local data cleared');
    } catch (e, stackTrace) {
      Log.error('Error clearing products local data', e, stackTrace);
      throw const StorageException(
        message: 'Failed to clear products local data',
      );
    }
  }
}
