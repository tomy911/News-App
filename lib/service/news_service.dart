import 'package:dio/dio.dart';
import 'package:mynewsapp/models/articles_model.dart';

class NewsService {
  final Dio dio;
  NewsService(this.dio);

  Future<List<ArticlesModel>> getResponce() async {
    var response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=bbe8576469774bda84b7ad854aa2e2ea',
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData['articles'];
    List<ArticlesModel> articlesmodels = [];

    for (var artical in articles) {
      ArticlesModel NewArtical = ArticlesModel(
        title: artical['title'],
        description: artical['description'],
        image: artical['urlToImage'],
      );
      articlesmodels.add(NewArtical);
    }

    return articlesmodels;
  }
}
