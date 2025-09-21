import 'package:dartz/dartz.dart';
import 'package:news_project/model/ArticleResponse/Article.dart';

abstract class ArticlesDataSource{
 Future<Either<List<Article>,String>> FetchArticles(String sourceId);

}
// string error
//list success