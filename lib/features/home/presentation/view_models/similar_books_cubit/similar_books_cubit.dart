import 'package:bloc/bloc.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/core/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksState> {
  SimilarBooksCubit(this.homeRepo) : super(SimilarBooksInitial());

   final HomeRepo homeRepo;

  Future<void>getsimilardBooks({required String category})async{

    emit(SimilarBooksLoading());
    var data =await homeRepo.fetchSimilarBooks(category: category);
    data.fold((failuer){
      emit(SimilarBooksFailuer(errorMsg: failuer.errorMsg));
    }, (books){
      emit(SimilarBooksSuccess(books: books));
    });
   
  }
}
