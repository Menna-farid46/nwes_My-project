import 'package:flutter/material.dart';
import 'package:news_project/core/remote/network/Api_Manager.dart';
import 'package:news_project/core/resource/StringsManager.dart';
import 'package:news_project/model/Category_model.dart';
import 'package:news_project/ui/home/widget/CategoryDetails/Categories_details_object.dart';
import 'package:news_project/ui/home/widget/home_widget.dart';
import 'package:news_project/ui/home/widget/custom_drawer.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryModel? categorymodel;

  //null

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ApiManager.getSources("general");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          categorymodel == null ? StringsManager.home : categorymodel!.title,
        ),
      ),
      drawer: CustomDrawer(() {
        Navigator.pop(context);
        setState(() {
          categorymodel = null; //ما هو بقا nullهيرجع ل homewidget
        });
      }),
      body:
          categorymodel ==
              null //ahooo
          ? HomeWidget(onCategoryClicked)
          : CategoriesDetailsObject(categorymodel!),
    );
  }

  onCategoryClicked(CategoryModel newcategorymodel) {
    setState(() {
      categorymodel = newcategorymodel;
    });
  }
}
