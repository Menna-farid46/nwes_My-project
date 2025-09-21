import 'package:dartz/dartz.dart';
import 'package:news_project/model/SourcesResponse/Source.dart';

abstract class SourcesDataSource{
  Future<Either<List<Source>,String>>Fetchsources(String category);
}