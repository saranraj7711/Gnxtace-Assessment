import 'dart:convert';

import 'package:gnxtach/models/api_response_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<Products>> fetchData() async {
    // print('function works');
    String url = 'https://dummyjson.com/products';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final deCoded = jsonDecode(response.body);

      List data = deCoded['products'];

      return data.map((e) => Products.fromJson(e)).toList();
    } else {
      throw Exception('somthing error');
    }
  }
}
