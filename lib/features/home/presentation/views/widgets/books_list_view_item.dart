import 'package:bookly_app/constants.dart';
import 'package:bookly_app/core/utils/styles.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/book_rating_item.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';


class BooksListViewItem extends StatelessWidget {
  const BooksListViewItem({super.key, required this.book});
  final BookModel book;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start
        ,
        children: [
       CustomBookImage(image: book.volumeInfo!.imageLinks?.thumbnail ?? ""),
      SizedBox(width: 30,),
     Expanded(
       child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           SizedBox(
            width: MediaQuery.of(context).size.width*0.5,
             child: Text(book.volumeInfo!.title!,style: Styles.textStyle20.copyWith(
              fontFamily: kGtSecterFine
             ),
             maxLines: 2,
             overflow: TextOverflow.ellipsis,
             ),
           ),
           SizedBox(height: 3,),

           SizedBox(
            width: MediaQuery.of(context).size.width*0.3,
            child: Text
            (
             (book.volumeInfo!.authors !=null  && book.volumeInfo!.authors!.isNotEmpty  )?book.volumeInfo!.authors![0]:"unKnown",
            style: Styles.textStyle14,
            maxLines: 1,
            overflow:TextOverflow.ellipsis ,
            ),
            
            ),
          
           SizedBox(height: 3,),
           Row(
             children: [
               Text("Free €",style: Styles.textStyle20.copyWith(fontWeight: FontWeight.bold),),
               Spacer(),
               BookRatingItem( //<-- api مفيش في ال 
                rating: 0,  
                count: 0,
               ),
             ],
           ),
         ],
       ),
     )

      ],),
    );
  }
}

