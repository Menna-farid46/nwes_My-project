import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_project/core/di/di.dart';
import 'package:news_project/core/remote/network/ApiManager.dart';
import 'package:news_project/core/resource/Appconstants.dart';
import 'package:news_project/model/Category_model.dart';
import 'package:news_project/model/SourcesResponse/Source.dart';
import 'package:news_project/ui/home/widget/ArticlesList/articles_widget.dart';
import 'package:news_project/ui/home/widget/CategoryDetails/ViewModel/CategoryDetailsViewModel.dart';
import 'package:provider/provider.dart';

class CategoryDetailsWidget extends StatelessWidget {
  CategoryModel categoryModel;
  CategoryDetailsWidget(this.categoryModel);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<CategoryDetailsViewModel>()..getSources(categoryModel.id),
      child:BlocBuilder<CategoryDetailsViewModel,CategoryDetailsStates>(
        builder: (context, state) {
          if(state is Success){
            List<Source> sources = state.sources;
            return DefaultTabController(
              length: sources.length,
              child: Padding(
                padding: REdgeInsets.all(16),
                child: Column(
                  children: [
                    TabBar(
                        isScrollable: true,
                        tabs: sources.map((source) => Tab(text: source.name,)).toList()
                    ),
                    SizedBox(height: 16.h,),
                    Expanded(
                      child: TabBarView(
                        children: sources.map((source) => ArticlesWidget(source)).toList(),
                      ),
                    )
                  ],
                ),
              ),
            );
          }
          if(state is Error){
            return Center(child: Text(state.errorMessage),);
          }
          return Center(child: CircularProgressIndicator(),);
        },
      ) ,
    )/*FutureBuilder(
        future: ApiManager.getSources(categoryModel.id),
        builder: (context, snapshot) {
          if(snapshot.connectionState ==ConnectionState.waiting){
            return Center(child: CircularProgressIndicator(),);
          }
          if(snapshot.hasError){
            return Center(child: Text(snapshot.error.toString()),);
          }
          if(snapshot.data!.status=="error"){
            return Center(child: Text(snapshot.data!.message!),);
          }
          List<Source> sources = snapshot.data?.sources??[];
          return DefaultTabController(
            length: sources.length,
            child: Padding(
              padding: REdgeInsets.all(16),
              child: Column(
                children: [
                  TabBar(
                      isScrollable: true,
                      tabs: sources.map((source) => Tab(text: source.name,)).toList()
                  ),
                  SizedBox(height: 16.h,),
                  Expanded(
                    child: TabBarView(
                      children: sources.map((source) => ArticlesWidget(source)).toList(),
                    ),
                  )
                ],
              ),
            ),
          );
        },
    )*/;
  }
}