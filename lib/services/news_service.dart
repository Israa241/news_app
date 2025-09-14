import 'package:dio/dio.dart';
import 'package:news_app/models/Article_model.dart';

class NewsService {
  final dio = Dio();

  Future<List<ArticleModel>> getNews({required String category}) async {
    try {
      Response response = await dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=01768123de144168a8a6019b9ebbe495',
      );

      Map<String, dynamic> jsonData = response.data;
      List<dynamic> artcles = jsonData['articles'];
      List<ArticleModel> articleList = [];

      for (var article in artcles) {
        ArticleModel articleModel = ArticleModel.fromJson(article);
        articleList.add(articleModel);
      }
      return articleList;
    } catch (e) {
      return [];
    }
  }
}
