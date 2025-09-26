import 'package:bookly_app/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookRatingItem extends StatelessWidget {
  const BookRatingItem({super.key, required this.rating, required this.count});
  final int rating,count;
  @override
  Widget build(BuildContext context) {
    return  Row(mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Icon(FontAwesomeIcons.solidStar,color: Colors.amber,size: 14,),
      SizedBox(width: 6.3,),
      Text(rating.toString() ,style: Styles.textStyle16,),
      SizedBox(width: 5,),
      Opacity(opacity: .6,
        child: Text("($count)",style: Styles.textStyle14.copyWith(fontWeight: FontWeight.w600)))

    ],);
  }
}

