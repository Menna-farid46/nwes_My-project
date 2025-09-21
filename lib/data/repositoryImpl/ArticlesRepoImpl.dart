import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_project/data/datasources/ArticlesDataSources.dart';
import 'package:news_project/data/repository/ArticlesRepo.dart';
import 'package:news_project/model/ArticleResponse/Article.dart';
@Injectable(as:ArticlesRepo )
class ArticlesRepoImp extends ArticlesRepo{
  ArticlesDataSource apiImpl;
  @factoryMethod
  ArticlesRepoImp(this.apiImpl);
  @override
  Future<Either<List<Article>, String>> FetchArticles(String sourceId) {
    return apiImpl.FetchArticles(sourceId);
  }

}