class Reviews {
  final int? rating;
  final String? comment;
  final String? reviewerName;

  Reviews({this.rating, this.comment, this.reviewerName});

  factory Reviews.fromJson(Map<String, dynamic> json) {
    return Reviews(
      rating: json['rating'],
      comment: json['comment'],
      reviewerName: json['reviewerName'],
    );
  }
}
