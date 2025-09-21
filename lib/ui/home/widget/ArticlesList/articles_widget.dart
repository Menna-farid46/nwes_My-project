import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_project/core/remote/network/ApiManager.dart';
import 'package:news_project/data/datasource_impl/ArticlesApiDataSourceImpl.dart';
import 'package:news_project/data/repositoryImpl/ArticlesRepoImpl.dart';
import 'package:news_project/model/SourcesResponse/Source.dart';
import 'package:news_project/ui/home/widget/ArticlesList/article_item.dart';
import 'package:provider/provider.dart';

import '../../../../core/di/di.dart';
import 'ViewModel/ArticlesListViewModel.dart';

class ArticlesWidget extends StatelessWidget {
  Source source;
  ArticlesWidget(this.source);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>getIt.get<ArticlesViewModel>()..getArticles(source.id!),
      child: BlocBuilder<ArticlesViewModel,ArticlesStates>(
        builder: (context, state) {
          switch(state){
            case Loading():{
              return Center(child: CircularProgressIndicator(),);
            }
            case Success():{
              var articles = state.articles;
              return ListView.separated(
                  itemBuilder: (context, index) =>ArticleItem(articles[index]) ,
                  separatorBuilder: (context, index) => SizedBox(height: 16,),
                  itemCount: articles.length);
            }
            case Error():{

              return Center(child: Text(state.errorMessage),);
            }
          }
        },
      ),
    )/*FutureBuilder(
        future: ApiManager.getArticles(source.id!),
        builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }
            if(snapshot.hasError){
              return Center(child: Text(snapshot.error!.toString()),);
            }
            var articlesResponse = snapshot.data;
            if(articlesResponse?.status=="error"){
              return Center(child: Text(articlesResponse?.message??""),);
            }
            var articles = articlesResponse?.articles??[];
            return ListView.separated(
                itemBuilder: (context, index) =>ArticleItem(articles[index]) ,
                separatorBuilder: (context, index) => SizedBox(height: 16,),
                itemCount: articles.length);

        },)*/;
  }
}
//return ListView.separated(
//           itemBuilder: (context, index) => ArticleItem(articles[index]),
//           separatorBuilder: (context, index) => SizedBox(height: 16.h),
//           itemCount: articles.length,
//         );