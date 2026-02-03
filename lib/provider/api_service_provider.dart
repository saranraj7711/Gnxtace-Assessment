import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/api_response_model.dart';

class ApiServiceProvider extends ChangeNotifier {
  bool isLoading = false;

  List<Products> productDetail = [];

  Future fetchData() async {
    isLoading = true;
    notifyListeners();

    try {
      final uri = 'https://dummyjson.com/products';

      final response = await http.get(Uri.parse(uri));
      // print(response.body);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        List data = decoded['products'];

        productDetail = data.map((e) => Products.fromJson(e)).toList();
      }
    } catch (e) {
      throw Exception('error : $e');
    }
    isLoading = false;
    notifyListeners();
  }
}
