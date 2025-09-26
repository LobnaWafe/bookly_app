import 'package:bookly_app/core/utils/api_service.dart';
import 'package:bookly_app/core/repos/home_repo_imp.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setUp() {
  getIt.registerSingleton<ApiService>(ApiService(dio: Dio()));

  getIt.registerSingleton<HomeRepoImp>(
    HomeRepoImp(apiService: getIt.get<ApiService>()),
  );
}
