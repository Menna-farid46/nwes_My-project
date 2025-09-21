import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news_project/core/resource/Appconstants.dart';

import '../../../model/ArticleResponse/ArticleResponse.dart';
import '../../../model/SourcesResponse/SourcesResponse.dart';
@singleton
class ApiManager{
  static Dio dio = Dio(
      BaseOptions(
          baseUrl: "https://newsapi.org"
      )
  );

  static Future<SourcesResponse> getSources(String category)async{
    // &category=sports
    var response = await dio.get("/v2/top-headlines/sources",queryParameters: {
      "apiKey": apikey,
      "category":category
    });
    var sourceResponse = SourcesResponse.fromJson(response.data);
    return sourceResponse;
  }

   Future<ArticlesResponse> getArticles(String source)async{
    var response = await dio.get("/v2/everything",queryParameters: {
      "sources":source,
      "apiKey":apikey
    });
    ArticlesResponse articlesResponse = ArticlesResponse.fromJson(response.data);
    return articlesResponse;
  }
}