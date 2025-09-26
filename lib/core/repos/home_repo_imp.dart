import 'package:bookly_app/core/errors/failure.dart';
import 'package:bookly_app/core/utils/api_service.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/core/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImp implements HomeRepo {
  final ApiService apiService;

  HomeRepoImp({required this.apiService});
  @override
  Future<Either<Failure, List<BookModel>>> fetchNewestBooks() async {
    try {
      var data = await apiService.get(
        endPoint: "volumes?q=Artificial intelligence&filter=free-ebooks&orderBy=newest",
      );

      List<BookModel> books = [];

      for (var i in data["items"]) {
        books.add(BookModel.fromJson(i));
      }

      return right(books);
    } on DioException catch (e) {
      return left(ServerFailure.dioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks()async {
     try {
      var data = await apiService.get(
       // endPoint: "volumes?q=flowers&filter=free-ebooks",
        endPoint: "volumes?q=programming&filter=free-ebooks",
      );

      List<BookModel> books = [];
      
      for (var i in data["items"]) {
        books.add(BookModel.fromJson(i));
      }
    

      return right(books);
    } on DioException catch (e) {
      return left(ServerFailure.dioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, List<BookModel>>> fetchSimilarBooks({required String category})async {
   try {
      var data = await apiService.get(
       // endPoint: "volumes?q=flowers&filter=free-ebooks",
        endPoint: "volumes?q=$category&filter=free-ebooks&sorting=relevance",
      );

      List<BookModel> books = [];
      
      for (var i in data["items"]) {
        books.add(BookModel.fromJson(i));
      }
     // print("books length = ${books.length}");

      return right(books);
    } on DioException catch (e) {
      return left(ServerFailure.dioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, List<BookModel>>> fetchSearchBooks({required String category})async {
   try {
      var data = await apiService.get(
       // endPoint: "volumes?q=flowers&filter=free-ebooks",
        endPoint: "volumes?q=$category&filter=free-ebooks",
      );

      List<BookModel> books = [];
      
      for (var i in data["items"]) {
        books.add(BookModel.fromJson(i));
      }
     // print("books length = ${books.length}");
    //  print("books length = ${books.length} , $books");

      return right(books);
    } on DioException catch (e) {
      return left(ServerFailure.dioException(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
