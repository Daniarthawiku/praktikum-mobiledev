import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../model/product.dart';
import '../dto/response/get_all_product_response.dart';
import '../../service/service_http_client.dart';

abstract class ProductRepository {
  Future<GetAllProductResponse> getAll();
  Future<Product> detail(int id);
  Future<String> insert(String name, int price);
  Future<String> update(int id, String name, int price);
  Future<String> delete(int id);
}

class ProductRepositoruImpl implements ProductRepository {
  ProductRepositoruImpl(this.api);

  final ServiceHttpClient api;
  static const path = '/api/product';

  @override
  Future<GetAllProductResponse> getAll() async {
    final response = await api.get(path);
    if (response.statusCode == 200) {
      return GetAllProductResponse.fromJson(response.body);
    }
    throw _requestError(response);
  }

  @override
  Future<Product> detail(int id) async {
    final response = await api.get('$path/$id');
    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      return Product.fromMap(jsonResponse['data']);
    }
    throw _requestError(response);
  }

  @override
  Future<String> insert(String name, int price) async {
    final response = await api.post(path, {'name': name, 'price': price});
    if (response.statusCode == 201) {
      final jsonResponse = json.decode(response.body);
      return jsonResponse['message'] as String;
    }
    throw _requestError(response);
  }

  @override
  Future<String> update(int id, String name, int price) async {
    final response = await api.put('$path/$id', {'name': name, 'price': price});
    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      return jsonResponse['message'] as String;
    }
    throw _requestError(response);
  }

  @override
  Future<String> delete(int id) async {
    final response = await api.
    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      return jsonResponse['message'] as String;
    }
    throw _requestError(response);
  }

  Exception _requestError(http.Response response) {
    final status = response.statusCode;
    if (status >= 500) {
      return Exception('Server mengalami gangguan (HTTP $status).');
    }
    if (status >= 404) {
      return Exception('Product tidak ditemukan.');
    }
    if (status >= 422) {
      final jsonResponse = json.decode(response.body);
      return Exception(jsonResponse['message'] ?? 'Data produk tidak valid.');
    }
    return Exception('Permintaan gagal (HTTP $status).');
  }
}
