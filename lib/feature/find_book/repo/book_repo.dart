import 'package:book_finder/feature/find_book/models/book_response_model.dart';
import 'package:book_finder/feature/find_book/services/book_service.dart';

class BookRepo{

  BookRepo(this.bookServiceBase);

  final BookServiceBase bookServiceBase;

  Future<List<Item>> searchBook(String searchItem) async {
    final bookResponse = await bookServiceBase.searchBook(searchItem);
    return bookResponse.items ?? [];
  }
}