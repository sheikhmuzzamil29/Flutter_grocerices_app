import 'package:SliceCut/network/network_client.dart';
import 'package:dio/dio.dart';

class ApiClient {
  final NetworkClient networkClient;
  ApiClient({required this.networkClient});
  Future<Response> getproduct() async {
    return await networkClient.getapi('/products');
  }

  Future<Response> getsingleproduct(int id) async {
    //Map<String, dynamic> body = {"id": id};
    return await networkClient.getapi('/products/$id');
  }

  Future<Response> getloginrequest(Map<String, dynamic> body) async {
    return await networkClient.postapi('/auth/login', body);
  }

  Future<Response> AddCartItem(Map<String, dynamic> body) async {
    return await networkClient.postapi('/carts', body);
  }

  Future<Response> removeCartItem(int id) async {
    return await networkClient.delete('/carts/$id');
  }

  Future<Response> allUsers() async {
    return await networkClient.getapi('/users');
  }
}
