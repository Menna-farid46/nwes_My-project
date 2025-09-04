import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_project/core/resource/StringsManager.dart';
import 'package:news_project/model/Category_model.dart';
import 'package:news_project/ui/home/widget/CategoryDetails/category_item.dart';

class HomeWidget extends StatelessWidget {
  void Function(CategoryModel categorymodel)onCategoryClicked;
  HomeWidget( this.onCategoryClicked);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(15),
      child: Column(
        children: [
          Text(
            StringsManager.welcome,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) => CategoryItem(index: index,
              categoryModel: CategoryModel.categories[index],
              onClick: (){
                onCategoryClicked(
                  CategoryModel.categories[index],
                );
              },),
              itemCount: CategoryModel.categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
