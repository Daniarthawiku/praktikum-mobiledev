import 'dart:convert';

class Product {
  final int? id;
  final String nama;
  final int price;
  Product({this.id, required this.nama, required this.price});

  Product copyWith({int? id, String? nama, int? price}) {
    return Product(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      price: price ?? this.price,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'nama': nama, 'price': price};
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int,
      nama: map['nama'] as String,
      price: map['price'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory Product.fromJson(String source) =>
      Product.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Product(id: $id, nama: $nama, price: $price)';

  @override
  bool operator ==(covariant Product other) {
    if (identical(this, other)) return true;

    return other.id == id && other.nama == nama && other.price == price;
  }

  @override
  int get hashCode => id.hashCode ^ nama.hashCode ^ price.hashCode;
}
