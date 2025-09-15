import 'package:bookia/core/services/api/endpoints.dart';
import 'package:dio/dio.dart';

class DioProvider {
  static late Dio dio;

  // init
  static init() {
    dio = Dio(BaseOptions(baseUrl: Endpoints.BaseUrl));
  }

  // post method
  static Future<Response> post({
    required String endpoint,
    Object? data,
    Map<String, dynamic>? queryparameters,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.post(
      endpoint,
      data: data,
      queryParameters: queryparameters,
      options: Options(
        headers: headers,
        // responseType:
        //     ResponseType
        //         .plain /*to block auto convert string to map<string , dynamic> */,
      ),
    );
  }

  // get method
  static Future<Response> get({
    required String endpoint,
    Object? data,
    Map<String, dynamic>? queryparameters,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.get(
      endpoint,
      data: data,
      queryParameters: queryparameters,
      options: Options(headers: headers),
    );
  }

  // put method
  static Future<Response> put({
    required String endpoint,
    Object? data,
    Map<String, dynamic>? queryparameters,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.put(
      endpoint,
      data: data,
      queryParameters: queryparameters,
      options: Options(headers: headers),
    );
  }

  // delete method
  static Future<Response> delete({
    required String endpoint,
    Object? data,
    Map<String, dynamic>? queryparameters,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.delete(
      endpoint,
      data: data,
      queryParameters: queryparameters,
      options: Options(headers: headers),
    );
  }
}
