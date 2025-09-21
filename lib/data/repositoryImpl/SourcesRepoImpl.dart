import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_project/data/repository/SourcesRepo.dart';
import 'package:news_project/model/SourcesResponse/Source.dart';

import '../datasources/SourcesDataSource.dart';
@Injectable(as:SourcesRepo )
class SourcesRepoImpl extends SourcesRepo{
  SourcesDataSource apiImpl;
  @factoryMethod
  SourcesRepoImpl(this.apiImpl);
  @override
  Future<Either<List<Source>, String>> Fetchsources(String category) async {
var response=await apiImpl.Fetchsources(category);
return response;
  }

}