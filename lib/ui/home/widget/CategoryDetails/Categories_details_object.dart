import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_project/core/remote/network/Api_Manager.dart';
import 'package:news_project/core/resource/Appconstants.dart';
import 'package:news_project/model/Category_model.dart';
import 'package:news_project/model/SourcesResponse/Source.dart';
import 'package:news_project/ui/home/widget/ArticlesList/articles_widget.dart';
import 'package:news_project/ui/home/widget/CategoryDetails/ViewModel/CategoryDetailsViewModel.dart';
import 'package:provider/provider.dart';

class CategoriesDetailsObject extends StatelessWidget {
  CategoryModel categoryModel;

  CategoriesDetailsObject(this.categoryModel);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CategoryDetialsViewModel()..getSource(categoryModel.id),
      child: Consumer<CategoryDetialsViewModel>(
        builder: (context, viewModel, child) {
          if(viewModel.isloading){
            return Center(child: CircularProgressIndicator(),);
          }
          if(viewModel.errorMessage!=null){
            return Center(child: Text(viewModel.errorMessage!,style: Theme.of(context).textTheme.headlineMedium,),);
          }
          List<Sources> sources = viewModel.sources??[];
          if(sources.isEmpty){
            return Center(child: Text("No sources found",style: Theme.of(context).textTheme.headlineMedium,),);
          }
          return DefaultTabController(
            length: sources.length,
            child: Padding(
              padding: REdgeInsets.all(16),
              child: Column(
                children: [
                  TabBar(
                    isScrollable: true,
                    tabs: sources.map((source) => Tab(text: source.name)).toList(),
                  ),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: TabBarView(
                      children: sources.map((source) => ArticlesWidget(source)).toList(),
                    ),
                  ),
                ],
              ),
            ),
          );

        },
      ),
    );
  }
}
