// lib/services/api.dart
import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api.petsocial.com',
    connectTimeout: Duration(seconds: 10),
    receiveTimeout: Duration(seconds: 10),
  ));

  static Future<dynamic> get(String path, {Map<String, dynamic>? params}) async {
    try {
      return await _dio.get(path, queryParameters: params);
    } catch (e) {
      throw _handleError(e);
    }
  }

  static Future<dynamic> post(String path, {dynamic data}) async {
    try {
      return await _dio.post(path, data: data);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // 处理错误
  static String _handleError(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return '网络超时，请检查网络连接';
        case DioExceptionType.badResponse:
          if (error.response?.statusCode == 404) {
            return '请求的资源不存在';
          } else if (error.response?.statusCode == 500) {
            return '服务器错误，请稍后再试';
          } else {
            return '请求失败，请稍后再试';
          }
        case DioExceptionType.cancel:
          return '请求已取消';
        default:
          return '网络错误，请检查网络后重试';
      }
    } else {
      return '未知错误，请稍后再试';
    }
  }

  // 具体API方法
  static Future<dynamic> getHomeFeed() async {
    return await get('/feed');
  }

  static Future<dynamic> getMallProducts() async {
    return await get('/mall/products');
  }

  static Future<dynamic> getMessages() async {
    return await get('/messages');
  }
}