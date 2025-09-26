import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/books_details_section.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/button_action.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_details_app_bar.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/similar_books_details_section.dart';
import 'package:flutter/material.dart';

class BookDetailsViewBody extends StatelessWidget {
  const BookDetailsViewBody({super.key, required this.book});
  final BookModel book;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                CustomBookDetailsAppBar(),

                SizedBox(height: 10),

                BooksDetailsSection(book: book,),

                SizedBox(height: 28),

                ButtonAction(book: book,),

                Expanded(child: SizedBox(height: 20)),

              
                SimilarBooksDetailsSection(book: book,),

                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ],
    );
  }
}




