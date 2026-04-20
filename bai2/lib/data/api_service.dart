import 'dart:convert';
import 'package:http/http.dart' as http;
import 'product.dart';

class ApiService {
  Future<Product> fetchProduct() async {
    // API lấy chi tiết sản phẩm 1
    final url = Uri.parse('https://fakestoreapi.com/products/1');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      return Product.fromJson(jsonResponse);
    } else {
      throw Exception('Failed to load product');
    }
  }
}
