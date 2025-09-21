import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_project/core/remote/network/ApiManager.dart';
import 'package:news_project/data/datasources/SourcesDataSource.dart';
import 'package:news_project/model/SourcesResponse/Source.dart';

@Injectable(as:SourcesDataSource )
class SourcesDaTaSourceApiImpl extends SourcesDataSource{

 ApiManager apiManager;
 @factoryMethod
 SourcesDaTaSourceApiImpl(this.apiManager);
  @override
  Future<Either<List<Source>, String>> Fetchsources(String category) async {
    try{
      var response = await ApiManager.getSources(category);
      if(response.status=="error"){
        return Right(response.message!);
      }else{
        return Left(response.sources??[]);
      }
    }catch(e){
      return Right(e.toString());


    }
  }

}