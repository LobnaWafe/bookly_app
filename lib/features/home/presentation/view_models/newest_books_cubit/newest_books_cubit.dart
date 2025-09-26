import 'package:bloc/bloc.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/core/repos/home_repo.dart';
import 'package:equatable/equatable.dart';

part 'newest_books_state.dart';

class NewestBooksCubit extends Cubit<NewestBooksState> {
  NewestBooksCubit(this.homeRepo) : super(NewestBooksInitial());

   final HomeRepo homeRepo;

  Future<void>getnewestdBooks()async{

    emit(NewestBooksLoading());
    var data =await homeRepo.fetchNewestBooks();
    data.fold((failuer){
      emit(NewestBooksFailuer(errorMsg: failuer.errorMsg));
    }, (books){
      emit(NewestBooksSuccess(books: books));
    });
   
  }
}
