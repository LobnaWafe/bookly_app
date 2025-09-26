import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/features/home/presentation/view_models/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/books_list_view_item.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_error_message.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_loading_indecator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class NewestBooksListView extends StatelessWidget {
  const NewestBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewestBooksCubit, NewestBooksState>(
      builder: (context, state) {
        if(state is NewestBooksSuccess){
        return ListView.builder(
          padding: EdgeInsets.all(0),
          shrinkWrap: true, //<--
          physics: NeverScrollableScrollPhysics(),
          itemCount: state.books.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),

              child: GestureDetector(
                onTap: () {

                  GoRouter.of(context).push(AppRouter.kBookDetailsView,extra: state.books[index]);

                },
                child: BooksListViewItem(book: state.books[index],),
              ),
            );
          },
        );
        }
        else if (state is NewestBooksFailuer){
        return CustomErrorMessage(errorMsg: state.errorMsg);
        }
        else{
          return CustomLoadingIndecator();
        }
      },
    );
  }
}
