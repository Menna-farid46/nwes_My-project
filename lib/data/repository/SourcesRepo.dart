import 'package:dartz/dartz.dart';

import '../../model/SourcesResponse/Source.dart';

abstract class SourcesRepo{
  Future<Either<List<Source>,String>>Fetchsources(String category);
}