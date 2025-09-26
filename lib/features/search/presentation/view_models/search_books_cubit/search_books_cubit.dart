import 'package:bloc/bloc.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/core/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'search_books_state.dart';

class SearchBooksCubit extends Cubit<SearchBooksState> {
  SearchBooksCubit(this.homeRepo) : super(SearchBooksInitial());
  final HomeRepo homeRepo;
  
 Future<void> getSearchBook({required String category})async{

  if (category.isNotEmpty) {
  emit(SearchBooksLoading());
   var data =await homeRepo.fetchSearchBooks(category: category);
   data.fold((failuer){
      emit(SearchBooksFailuer(errorMsg: failuer.errorMsg));
    }, (books){
      emit(SearchBooksSuccess(books: books));
    });
}else{
  emit(SearchBooksEmpty());
}


  }
}
