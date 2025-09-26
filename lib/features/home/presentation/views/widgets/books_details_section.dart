import 'package:bookly_app/core/utils/styles.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/book_rating_item.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';

class BooksDetailsSection extends StatelessWidget {
  const BooksDetailsSection({super.key, required this.book});
 
  final BookModel book;
  @override
  Widget build(BuildContext context) {
    // var bookDetails = ModalRoute.of(context)!.settings.arguments as BookModel;//<--

    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.23),
          child: CustomBookImage(image: book.volumeInfo!.imageLinks!.thumbnail!,),//<--
        ),

        SizedBox(height: 30),

        Center(child: Text(book.volumeInfo!.title!, style: Styles.textStyle30,
        textAlign: TextAlign.center,)),
        SizedBox(height: 3),
        Opacity(
          opacity: .7,
          child: Text(
            (book.volumeInfo!.authors !=null &&book.volumeInfo!.authors!.isNotEmpty )?
            book.volumeInfo!.authors![0]:"unKnown",
            style: Styles.textStyle18.copyWith(fontStyle: FontStyle.italic),
          ),
        ),

        SizedBox(height: 8),

         BookRatingItem( //<-- api مفيش في ال 
                rating: 0,  
                count: 0,
               ),
      ],
    );
  }
}