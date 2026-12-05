import 'dart:convert';

import 'package:bahan_tepe/model/product.dart';

class GetAllProductResponse {
  final String message;
  final List<Product> data;
  final int status;

  GetAllProductResponse({
    required this.message,
    required this.data,
    required this.status,
  });

  GetAllProductResponse copyWith({
    String? message,
    List<Product>? data,
    int? status,
  }) => GetAllProductResponse(
    message: message ?? this.message,
    data: data ?? this.data,
    status: status ?? this.status,
  );

  factory GetAllProductResponse.fromJson(String str) =>
      GetAllProductResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory GetAllProductResponse.fromMap(Map<String, dynamic> json) =>
      GetAllProductResponse(
        message: json["message"],
        data: List<Product>.from(json["data"].map((x) => Product.fromMap(x))),
        status: json["status"],
      );

  Map<String, dynamic> toMap() => {
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toMap())),
    "status": status,
  };
}
