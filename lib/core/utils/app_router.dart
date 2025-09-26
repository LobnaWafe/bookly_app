import 'package:bookly_app/core/utils/service_locator.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/core/repos/home_repo_imp.dart';
import 'package:bookly_app/features/home/presentation/view_models/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/book_details_view.dart';
import 'package:bookly_app/features/home/presentation/views/home_view.dart';
import 'package:bookly_app/features/search/presentation/view_models/search_books_cubit/search_books_cubit.dart';
import 'package:bookly_app/features/search/presentation/views/search_view.dart';
import 'package:bookly_app/features/splash/presentation/views/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {

static final kHomeView="/homeView";
static final kBookDetailsView="/bookDetailsView";
static final kSearchView="/searchView";

static final router = GoRouter(
  routes: [GoRoute(path: '/', builder: (context, state) =>const SplashView()),
  GoRoute(path: kHomeView, builder: (context, state) =>const HomeView()),

  GoRoute(path: kBookDetailsView,
   builder: (context, state) => BlocProvider(
    create: (context) => SimilarBooksCubit(getIt.get<HomeRepoImp>()),
    child:  BookDetailsView(book: state.extra as BookModel ,),
  )),


  GoRoute(path: kSearchView, builder: (context, state)=> BlocProvider(
    create: (context) => SearchBooksCubit(getIt.get<HomeRepoImp>()),
    child: SearchView(),
  )),
  ],
);

}