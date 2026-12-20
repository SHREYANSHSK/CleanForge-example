import 'package:shopforge_demo/features/auth/domain/entities/auth_entity.dart';
import 'package:shopforge_demo/common/core/utils/type_def/type_def.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_request_entity.dart';

abstract class AuthRepository {
  ResultFuture<AuthEntity> getAuthData({required AuthRequestEntity request});
}
