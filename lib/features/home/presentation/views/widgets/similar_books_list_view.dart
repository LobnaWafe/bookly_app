import 'package:bookly_app/features/home/presentation/view_models/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_error_message.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_loading_indecator.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimilarBooksListView extends StatelessWidget {
  const SimilarBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarBooksCubit, SimilarBooksState>(
      builder: (context, state) {

        if (state is SimilarBooksSuccess) {
  return SizedBox(
    height: MediaQuery.of(context).size.height * .13,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: state.books.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: CustomBookImage(image:state.books[index].volumeInfo!.imageLinks?.thumbnail ?? "" ,),
        );
      },
    ),
  );
}else if(state is SimilarBooksFailuer){
    return CustomErrorMessage(errorMsg: state.errorMsg);
}else{

  return const CustomLoadingIndecator();
}
      },
    );
  }
}

// class CustomSimilarListViewItem extends StatelessWidget {
//   const CustomSimilarListViewItem({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return AspectRatio(
//       aspectRatio: 2.8 / 4,
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.red,
//           borderRadius: BorderRadius.circular(8),
//           image: DecorationImage(
//             image: AssetImage(AssetsData.testImage),

//             fit: BoxFit.fill,
//           ),
//         ),
//       ),
//     );
//   }
// }
