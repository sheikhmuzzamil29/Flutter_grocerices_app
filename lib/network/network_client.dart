import 'package:SliceCut/errors/remoteException.dart';
import 'package:SliceCut/utils/url.dart';
import 'package:dio/dio.dart';

class NetworkClient {
  Dio _dio = Dio();
  NetworkClient({String? baseURL}) {
    BaseOptions baseOptions = BaseOptions(
      baseUrl: baseURL ?? Url.baseURL_dev,
      connectTimeout: Duration(milliseconds: 20000),
      receiveTimeout: Duration(milliseconds: 20000),
      contentType: "application/json",
    );
    _dio = Dio(baseOptions);
    _dio.interceptors.add(
      LogInterceptor(
        // requestHeader: true,
        // responseHeader: true,
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    );
  }
  Future<Response> getapi(
    String url, {
    Map<String, dynamic>? params,
    String? token,
  }) async {
    Response response;
    try {
      Map<String, dynamic> map = {"Accept": "application/json"};
      if (token != null) {
        map.addAll({"Authorization": "bearer $token"});
      }
      response = await _dio.get(
        url,
        queryParameters: params,
        options: Options(headers: map),
      );
      return response;
    } on DioException catch (excption) {
      throw Remoteexception(exp: excption);
    }
  }

  Future<Response> postapi(
    String url,
    Map<String, dynamic> body, {
    String? token,
  }) async {
    try {
      Response response;
      Map<String, dynamic> map = {"Accept": "application/json"};
      if (token != null) map.addAll({"Authorization": "Bearer $token"});
      response = await _dio.post(
        url,
        data: body,
        options: Options(headers: map),
      );
      return response;
    } on DioException catch (e) {
      throw Remoteexception(exp: e);
    }
  }

  Future<Response> delete(String url, {String? token}) async {
    Response response;

    try {
      Map<String, dynamic> map = {"Accept": "application/json"};
      if (token != null) map.addAll({"Authorization": "Bearer $token"});
      response = await _dio.delete(url, options: Options(headers: map));

      return response;
    } on DioException catch (exception) {
      throw Remoteexception(exp: exception);
    }
  }
}
