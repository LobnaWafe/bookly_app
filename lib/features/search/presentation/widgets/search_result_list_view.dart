import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/books_list_view_item.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_loading_indecator.dart';
import 'package:bookly_app/features/search/presentation/view_models/search_books_cubit/search_books_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBooksCubit, SearchBooksState>(
      builder: (context, state) {

        if (state is SearchBooksSuccess) {
  return ListView.builder(
    padding: EdgeInsets.all(0),
    itemCount: state.books.length,
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: GestureDetector(
          onTap: () {
            GoRouter.of(context).push(AppRouter.kBookDetailsView , extra: state.books[index]);
          },
          child: BooksListViewItem(book: state.books[index])

        ),
      );
    },
  );
}else if (state is SearchBooksFailuer){
  return Center(child: Text("Not Found  ＞﹏＜"));
}
else if(state is SearchBooksLoading){
  return CustomLoadingIndecator();
}
else{
  return Center(child: Text("No Search"));
}
      },
    );
  }
}
