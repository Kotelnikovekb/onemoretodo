import 'package:dio/dio.dart';

import 'interceptors/curl_logger_interceptor.dart';

class HttpClient {
  HttpClient._internal(){
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://dummyjson.com',
        responseType: ResponseType.json,
      ),
    );
    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.add(CurlLoggerInterceptor(printOnSuccess: true));
  }

  static final HttpClient _instance = HttpClient._internal();

  static HttpClient get instance => _instance;

  late Dio _dio;

  Dio get dio => _dio;

  String _buildPath(String template, Map<String, dynamic>? params) {
    if (!template.startsWith('/')) {
      template = '/$template';
    }
    var path = template;
    params?.forEach((key, value) {
      path = path.replaceAll(':$key', value.toString());
    });
    return path;
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? pathParams,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
  }) async {
    final resolved = _buildPath(path, pathParams);
    return _dio.get<T>(
      resolved,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      options: Options(headers: headers),
    );
  }

  Future<Response<T>> post<T>(
      String path, {
        Map<String, dynamic>? pathParams,
        dynamic data,
        Map<String, dynamic>? queryParameters,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        String? auth,
      }) {
    final resolved = _buildPath(path, pathParams,);
    return _dio.post<T>(
      resolved,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      options:
      (auth != null)
          ? Options(headers: {'Authorization': 'Bearer $auth'})
          : null,
    );
  }

  Future<Response<T>> put<T>(
      String path, {
        Map<String, dynamic>? pathParams,
        dynamic data,
        Map<String, dynamic>? queryParameters,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
      }) {
    final resolved = _buildPath(path, pathParams);
    return _dio.put<T>(
      resolved,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
    );
  }
}
