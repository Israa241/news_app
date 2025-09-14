class ArticleModel {
  final String? img;
  final String title;
  final String? subTitle;

  const ArticleModel({
    required this.img,
    required this.title,
    required this.subTitle,
  });

  factory ArticleModel.fromJson(json)
  {
    return ArticleModel(
          img: json['urlToImage'],
          title: json['title'],
          subTitle: json['description'],
        );
  }
}
