import 'package:news_project/core/resource/AssetsManager.dart';
import 'package:news_project/core/resource/StringsManager.dart';

class CategoryModel {
  String title;
  String ImagePath;
  String id;

  CategoryModel({
    required this.title,
    required this.ImagePath,
    required this.id
  });

  static List<CategoryModel>categories = [

    CategoryModel(title: StringsManager.general,
        ImagePath: AssetsManager.earth,
        id: "general"),
    CategoryModel(title: StringsManager.business,
        ImagePath: AssetsManager.money,
        id: "business"),
    CategoryModel(title: StringsManager.sport,
        ImagePath: AssetsManager.sports,
        id: "sports"),
    CategoryModel(title: StringsManager.technology,
        ImagePath: AssetsManager.technology,
        id: "technology"),
    CategoryModel(title: StringsManager.health,
        ImagePath: AssetsManager.health,
        id: "health"),
    CategoryModel(title: StringsManager.entraintament,
        ImagePath: AssetsManager.popcorn,
        id: "entertainment"),

  ];
}