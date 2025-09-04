import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:news_project/core/resource/Appconstants.dart';
import 'package:news_project/model/ArticleResponse/ArticleResponse.dart';
import 'package:news_project/model/SourcesResponse/SourcesResponse.dart';

//how application talk with api manager
//v2/top-headlines/sources?apiKey=197100dec9cb4a4ba2d5fd099b97ba2e&category
// =sports
class ApiManager {
  static Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://newsapi.org",
      sendTimeout: Duration(seconds: 10),
    ),
  ); //لينك سيرفر

  static Future<SourcesResponse?> getSources(String category) async {
    // lma ab3tlo request herd 3lea b response hwo da
    var response = await dio.get(
      "/v2/top-headlines/sources", //path endpoints
      queryParameters: {"apiKey": apikey, "category": category},
    );
    // 3mlt model class SourceResponse = big json object
    // source nfso object
    //34an data el gay a7wlo l object w akdr a4t8l 3leh
    var sourceResponse = SourcesResponse.fromJson(response.data);
    return sourceResponse;
  }

  static Future<ArticleResponse?> getArticles(String source) async {
    var response = await dio.get(
      "/v2/everything",
      queryParameters: {"sources": source, "apiKey": apikey},
    );
    ArticleResponse articleResponse = ArticleResponse.fromJson(response.data);
    return articleResponse;
  }
}
