import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/features/home/presentation/view_models/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_error_message.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_loading_indecator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FeaturedBookListView extends StatelessWidget {
  const FeaturedBookListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
      builder: (context, state) {

      //  BlocProvider.of<FeaturedBooksCubit>(context).getfeaturedBooks();
        if(state is FeaturedBooksSuccess){
        return SizedBox(
          height: MediaQuery.of(context).size.height * .3,
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: GestureDetector(
                  onTap: (){
                     GoRouter.of(context).push(AppRouter.kBookDetailsView,extra: state.books[index]);

                  },
                  child: CustomBookImage(image: state.books[index].volumeInfo!.imageLinks?.thumbnail ?? "")),
              );
            },
          ),
        );}
        else if(state is FeaturedBooksFauiler){
          return CustomErrorMessage(errorMsg: state.errorMsg);
        }
        else{
           return CustomLoadingIndecator();
        }
      },
    );
  }
}
