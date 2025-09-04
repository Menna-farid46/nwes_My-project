import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_project/core/remote/network/Api_Manager.dart';
import 'package:news_project/model/SourcesResponse/Source.dart';
import 'package:news_project/ui/home/widget/ArticlesList/article_item.dart';
import 'package:provider/provider.dart';

import 'ViewModel/ArticlesListViewModel.dart';

class ArticlesWidget extends StatelessWidget {
  Sources source;

  ArticlesWidget(this.source);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ArticlesViewModel()..getArticles(source.id!),
      child: Consumer<ArticlesViewModel>(
        builder: (context, viewModel, child) {
          if(viewModel.isLoading){
            return Center(child: CircularProgressIndicator(),);
          }
          if(viewModel.errorMessage!=null){
            return Center(child: Text(viewModel.errorMessage!),);
          }
          var articles = viewModel.articles??[];
          return ListView.separated(
              itemBuilder: (context, index) =>ArticleItem(articles[index]) ,
              separatorBuilder: (context, index) => SizedBox(height: 16,),
              itemCount: articles.length);
        },
      ),
    );
  }
}
//return ListView.separated(
//           itemBuilder: (context, index) => ArticleItem(articles[index]),
//           separatorBuilder: (context, index) => SizedBox(height: 16.h),
//           itemCount: articles.length,
//         );