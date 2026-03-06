import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static const String _url = 'https://fakestoreapi.com/products';

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http
          .get(Uri.parse(_url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> list = jsonDecode(response.body) as List<dynamic>;
        return list
            .map((json) => Product.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Lỗi máy chủ: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Không có kết nối Internet. Vui lòng kiểm tra mạng.');
    } on HttpException {
      throw Exception('Không thể kết nối đến máy chủ.');
    } on FormatException {
      throw Exception('Dữ liệu phản hồi không hợp lệ.');
    } catch (e) {
      throw Exception('Đã xảy ra lỗi: ${e.toString()}');
    }
  }
}
