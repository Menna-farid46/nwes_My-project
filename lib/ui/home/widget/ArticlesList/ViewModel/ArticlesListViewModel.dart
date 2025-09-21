import 'package:flutter/material.dart';
import 'package:news_project/data/repository/ArticlesRepo.dart';
import 'package:news_project/model/ArticleResponse/Article.dart';

import '../../../../../core/remote/network/ApiManager.dart';
import 'package:bloc/bloc.dart';

class ArticlesViewModel extends Cubit<ArticlesStates> {
  ArticlesViewModel(this.articlesRepo) : super(Loading());
  ArticlesRepo articlesRepo;

  getArticles(String sourceId) async {
    emit(Loading());
    var response = await articlesRepo.FetchArticles(sourceId);
    return response.fold(
      (articles) {
        emit(Success(articles));
      },
      (error) {
        emit(Error(error));
      },
    );
    /*
    if(response?.status=="error"){
     // server error state
      emit(Error(response!.message!));
    }else{
      // success articles state
      emit(Success(response?.articles??[]));
      // error exception state
      emit(Error(e.toString()));
    }
  }
     */
  }
}

sealed class ArticlesStates {}

class Loading extends ArticlesStates {}

class Success extends ArticlesStates {
  List<Article> articles;

  Success(this.articles);
}

class Error extends ArticlesStates {
  String errorMessage;

  Error(this.errorMessage);
}
