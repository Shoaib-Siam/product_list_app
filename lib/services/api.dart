import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart'; // Import the model

class ApiService {
  static const String _baseUrl = 'http://35.73.30.144:2008/api/v1';

  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/ReadProduct'));

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonResponse = jsonDecode(response.body);

      List<dynamic> data = jsonResponse['data'];

      return data.map((item) => Product.fromJson(item)).toList();
    } else {
      throw Exception(
        'Failed to load products. Status code: ${response.statusCode}',
      );
    }
  }
}
