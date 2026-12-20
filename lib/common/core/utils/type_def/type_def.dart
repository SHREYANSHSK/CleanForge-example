import 'package:shopforge_demo/common/core/utils/errors/result.dart';

typedef ResultFuture<T> = Future<Result<T>>;

typedef ResultVoid = ResultFuture<void>;

typedef DataMap = Map<String, dynamic>;

typedef DynamicRouteCreator<T> = String Function(T value);
