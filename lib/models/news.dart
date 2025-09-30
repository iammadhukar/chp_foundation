class News {
  final String title;
  final String content;
  final String imageUrl;
  final int updatedOn;

  News({
    required this.title,
    required this.content,
    required this.imageUrl,
    required this.updatedOn,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      content: json["content"],
      title: json["title"],
      imageUrl: json["imageUrl"],
      updatedOn: json["updatedOn"],
    );
  }
}
