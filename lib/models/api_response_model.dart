import 'package:gnxtach/models/reviews_model.dart';

import 'dimension_model.dart';

class Products {
  final String? title;
  final double? price;
  final String? description;
  final List<String>? tags;
  final Dimensions? dimensions;
  final List<Reviews>? reviews;
  final List<String>? images;

  Products({
    this.title,
    this.price,
    this.description,
    this.tags,
    this.dimensions,
    this.reviews,
    this.images,
  });

  factory Products.fromJson(Map<String, dynamic> json) {
    return Products(
      title: json['title'],
      price: json['price'].toDouble(),
      description: json['description'],
      tags: List<String>.from(json['tags']),
      dimensions: Dimensions.fromJson(json['dimensions']),
      reviews: (json['reviews'] as List)
          .map((e) => Reviews.fromJson(e))
          .toList(),
      images: List<String>.from(json['images']),
    );
  }
}
