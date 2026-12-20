import 'package:shopforge_demo/common/core/utils/errors/exceptions.dart';
import 'package:shopforge_demo/common/core/utils/logger/app_logger.dart';
import 'package:shopforge_demo/common/resources/network_resources/api_endpoints.dart';
import 'package:shopforge_demo/common/resources/network_resources/rest_client/rest_client.dart';
import 'package:shopforge_demo/features/auth/data/models/auth_model.dart';
import 'package:shopforge_demo/features/auth/data/models/auth_request_model.dart';
import 'package:shopforge_demo/features/auth/domain/entities/auth_request_entity.dart';

abstract class AuthRemoteDataSource {
  /// Authenticates a user against `POST /auth/login`.
  Future<AuthModel> fetchAuthData(AuthRequestEntity request);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final RestClient _restClient;

  AuthRemoteDataSourceImpl(this._restClient);

  @override
  Future<AuthModel> fetchAuthData(AuthRequestEntity request) async {
    try {
      final requestModel = AuthRequestModel.fromEntity(request);
      final response = await _restClient.post(
        APIEndpoints.loginEndPoint,
        data: requestModel.toJson(),
      );
      return AuthModel.fromJson(response as Map<String, dynamic>);
    } on NoInternetException {
      rethrow;
    } on APIException {
      rethrow;
    } catch (e, stackTrace) {
      Log.warning('Unexpected error while logging in', e, stackTrace);
      throw APIException(message: e.toString(), statusCode: -1);
    }
  }
}
