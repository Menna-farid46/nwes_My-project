import 'package:dartz/dartz.dart';
import '../../model/ArticleResponse/Article.dart';

abstract class ArticlesRepo{
  Future<Either<List<Article>,String>> FetchArticles(String sourceId);

}