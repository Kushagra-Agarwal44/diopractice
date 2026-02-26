import 'package:dio/dio.dart';
import 'package:diopractice/core/data/local/secure_storage/isecure_storage.dart';
import 'package:diopractice/core/data/local/secure_storage/secure_storage.dart';
import 'package:diopractice/core/data/local/secure_storage/secure_storage_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



final networkServiceInterceptorProvider = Provider<NetworkServiceInterceptor>((ref){
  return NetworkServiceInterceptor(ref.watch(secureStorageProvider)) ;
});


final class NetworkServiceInterceptor extends Interceptor {
  // final Dio _dio;
  final IsecureStorage _secureStorage;
  NetworkServiceInterceptor(
    // this._dio, 
  this._secureStorage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await _secureStorage.read(accessTokenKey);
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';
    options.headers['Authorization'] = 'Bearer $accessToken';
    super.onRequest(options, handler);

  }




  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
     
    }
    super.onError(err, handler);
  }
}
