//hatgeb data mn any source
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_project/core/remote/network/ApiManager.dart';
import 'package:news_project/data/datasources/ArticlesDataSources.dart';
import 'package:news_project/model/ArticleResponse/Article.dart';
@Injectable(as:ArticlesDataSource )
//datasource hwa handle logic
class ArticlesApiDataSourceImpl extends ArticlesDataSource {
  ApiManager apiManager;
@factoryMethod
  ArticlesApiDataSourceImpl(this.apiManager);

  //construct injection
  //w na b create object mn datasourceimpl hb3tlo object m3mol gahz
  @override
  Future<Either<List<Article>, String>> FetchArticles(String sourceId) async {
    try {
      var response = await apiManager.getArticles(sourceId);
      if (response.status == "error") {
        return Right(response.message!);
        //server error
      } else {
        return Left(response.articles ?? []);
        //server success
      }
    } catch (e) {
      return Right(e.toString());
    }
  }
}
