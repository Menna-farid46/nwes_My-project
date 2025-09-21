// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/datasource_impl/ArticlesApiDataSourceImpl.dart' as _i714;
import '../../data/datasource_impl/SourcesDataSource_impl.dart' as _i226;
import '../../data/datasources/ArticlesDataSources.dart' as _i1034;
import '../../data/datasources/SourcesDataSource.dart' as _i413;
import '../../data/repository/ArticlesRepo.dart' as _i521;
import '../../data/repository/SourcesRepo.dart' as _i259;
import '../../data/repositoryImpl/ArticlesRepoImpl.dart' as _i363;
import '../../data/repositoryImpl/SourcesRepoImpl.dart' as _i881;
import '../remote/network/ApiManager.dart' as _i808;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i808.ApiManager>(() => _i808.ApiManager());
    gh.factory<_i413.SourcesDataSource>(
      () => _i226.SourcesDaTaSourceApiImpl(gh<_i808.ApiManager>()),
    );
    gh.factory<_i1034.ArticlesDataSource>(
      () => _i714.ArticlesApiDataSourceImpl(gh<_i808.ApiManager>()),
    );
    gh.factory<_i259.SourcesRepo>(
      () => _i881.SourcesRepoImpl(gh<_i413.SourcesDataSource>()),
    );
    gh.factory<_i521.ArticlesRepo>(
      () => _i363.ArticlesRepoImp(gh<_i1034.ArticlesDataSource>()),
    );
    return this;
  }
}
