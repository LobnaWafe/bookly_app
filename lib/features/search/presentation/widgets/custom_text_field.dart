
import 'package:bookly_app/features/search/presentation/view_models/search_books_cubit/search_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return  TextField(
      onChanged: (value){
        BlocProvider.of<SearchBooksCubit>(context).getSearchBook(category: value);
        print("value $value");
      },
      decoration: InputDecoration(
        hintText: "Search",
        suffixIcon: IconButton(onPressed: (){}, icon: Icon(size: 18,
          FontAwesomeIcons.magnifyingGlass
        )),
        enabledBorder: buildingOutLineBorder(),
        focusedBorder: buildingOutLineBorder()
      ),
    );
  }


  OutlineInputBorder buildingOutLineBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
         borderSide: BorderSide(
          color: Colors.grey
         )
      );
  }
}