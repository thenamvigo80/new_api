class Article {
  final String title;
  final String author;
  final String description;
  final String url;
  final String urlToImage;
  final String content;
  final String sourceName;

  Article({
    required this.title,
    required this.author,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.content,
    required this.sourceName,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      author: json['author'] ?? 'Unknown',
      description: json['description'] ?? '',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
      content: json['content'] ?? '',
      sourceName: json['source']?['name'] ?? '',
    );
  }
}
