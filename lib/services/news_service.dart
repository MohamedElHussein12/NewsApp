import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class NewsService {
  final Dio dio;

  NewsService(this.dio);
  Future<List<ArticleModel>> getNews({required String category}) async {
    try {
      var res = await dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&apiKey=02c99878edb7495f93a89f3f95a6e28b&category=$category',
      );
      Map<String, dynamic> jsonData = res.data;
      List<dynamic> articles = jsonData["articles"];
      List<ArticleModel> articlesList = [];
      for (var article in articles) {
        ArticleModel articleModel = ArticleModel(
          image: article["urlToImage"],
          title: article["title"],
          supTitle: article["description"],
        );
        articlesList.add(articleModel);
      }
      return articlesList;
    } catch (e) {
      return [];
    }
  }
}
