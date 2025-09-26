import 'package:bookly_app/core/utils/styles.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/similar_books_list_view.dart';
import 'package:flutter/material.dart';

class SimilarBooksDetailsSection extends StatelessWidget {
  const SimilarBooksDetailsSection({super.key, required this.book});
   final BookModel book;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "You can also like",
          style: Styles.textStyle16.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 16),
        (book.volumeInfo!.categories != null)?
        SimilarBooksListView():
        Text("Sorry , not found  ＞︿＜")
        ,
      ],
    );
  }
}