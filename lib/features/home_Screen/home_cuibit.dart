import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app_iti/model/article_model.dart';
import 'home_state.dart';
import 'package:dio/dio.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  final dio = Dio();

  Future<void> getHeadLineData() async {
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          'q': 'everything',
          'apiKey':'9feea7d7c13d42ad8aa83a2ace791523'
        },
      );
      final articles = response.data['articles'] as List;
      print(articles);
      final data = articles.map((art) => ArticleModel.fromJson(art),)
          .toList();
      print(data);
      emit(HomeSuccess(data));
    } on DioException catch (e) {
      print(e.message ?? "there ia an Error");
      emit(HomeFailure(e.message ?? ""));
    } catch (e) {
      print(e.toString() ?? "there is an error");
      emit(HomeFailure(e.toString() ?? ""));
    }
  }

  Future<void> searchEndPoints({required String query}) async {
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          'q': query,
          'apiKey': '9feea7d7c13d42ad8aa83a2ace791523'
        },
      );
      final articles = response.data['articles'] as List;
      print(articles);
      final data = articles.map((art) => ArticleModel.fromJson(art),)
          .toList();
      print(data);
      emit(HomeSuccess(data));
    } on DioException catch (e) {
      print(e.message ?? "there ia an Error");
      emit(HomeFailure(e.message ?? ""));
    }
  }
}
