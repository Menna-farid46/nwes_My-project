import 'package:flutter/cupertino.dart';
import 'package:news_project/core/remote/network/Api_Manager.dart';
import 'package:news_project/model/SourcesResponse/Source.dart';

class CategoryDetialsViewModel extends ChangeNotifier {
  List<Sources>? sources;
  bool isloading = false;
  String? errorMessage;

  getSource(String category) async {
    try {
      isloading = true;
      notifyListeners();

      var response = await ApiManager.getSources(category);
      isloading = false;
      notifyListeners();

      if (response?.status == "error") {
        errorMessage = response?.message;
      } else {
        sources = response?.sources;
      }
      notifyListeners();
    } catch (e) {
      isloading = false;
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}
