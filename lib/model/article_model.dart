class ArticleModel {
  String? author;
  String? title;
  String? description;
  String? urlToImage;
  String? publishedAt;

  ArticleModel({
    this.title,
    this.urlToImage,
    this.description,
    this.author,
    this.publishedAt
  });

  factory ArticleModel.fromJson(Map<String,dynamic> json){
    return ArticleModel(
        title: json["title"],
        urlToImage: json["urlToImage"],
        description:json["description"],
        author:json["author"],
        publishedAt:json["publishedAt"]
    );
  }
}