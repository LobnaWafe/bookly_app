import 'package:bookly_app/core/utils/functions/launch_custom_url.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_button_action.dart';
import 'package:flutter/material.dart';


class ButtonAction extends StatelessWidget {
  const ButtonAction({super.key, required this.book});
  final BookModel book;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: CustomButtonAction(
              text: "free",
              textColor: Colors.black,
              backGroundColor: Colors.white,
              onPressed: () {},
            ),
          ),

          Expanded(
            child: CustomButtonAction(
              text: getText(book),
              textColor: Colors.white,
              backGroundColor: const Color.fromARGB(255, 230, 103, 64),
              onPressed: () async {
              launchCustomUrl(context, book.volumeInfo!.previewLink!);
              },
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
  
 String getText(BookModel book) {
  if(book.volumeInfo!.previewLink == null){
    return "Not Avilable";
  }
  else{
    return "Free Preview";
  }
 }
}
