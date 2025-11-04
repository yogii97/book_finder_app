import 'dart:async';
import 'package:book_finder/feature/find_book/models/book_response_model.dart';
import 'package:book_finder/feature/find_book/providers/local_fav_book_storage.dart';
import 'package:book_finder/feature/find_book/repo/book_repo.dart';
import 'package:flutter/foundation.dart';

/// Represents the different UI states of the search screen
enum BookStateStatus { initial, loading, loaded, empty, error }

class BookProvider extends ChangeNotifier {
  final BookRepo bookRepo;
  final LocalStorageService localStorageService;

  BookProvider({
    required this.bookRepo,
    required this.localStorageService,
  }) {
    _loadFavorites();
  }

  BookStateStatus _status = BookStateStatus.initial;

  BookStateStatus get status => _status;

  String _errorMessage = '';

  String get errorMessage => _errorMessage;

  List<Item> _books = [];

  List<Item> get books => _books;

  List<Item> _favorites = [];

  List<Item> get favorites => _favorites;

  Timer? _debounce;

  /// -------------------------------
  /// SEARCH BOOKS WITH DEBOUNCE
  /// -------------------------------
  void searchBooks(String query) {
    if (query.isEmpty) {
      _books = [];
      _status = BookStateStatus.initial;
      notifyListeners();
      return;
    }

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () async {
      _status = BookStateStatus.loading;
      notifyListeners();

      try {
        final items = await bookRepo.searchBook(query);
        if (items.isEmpty) {
          _status = BookStateStatus.empty;
        } else {
          _books = items;
          _status = BookStateStatus.loaded;
        }
      } catch (e) {
        _errorMessage = e.toString();
        _status = BookStateStatus.error;
      }

      notifyListeners();
    });
  }

  void toggleFavorite(Item book) async {
    if (_favorites.any((b) => b.id == book.id)) {
      _favorites.removeWhere((b) => b.id == book.id);
    } else {
      _favorites.add(book);
    }
    await localStorageService.saveFavorites(_favorites);
    notifyListeners();
  }

  bool isFavorite(String id) => _favorites.any((book) => book.id == id);

  Future<void> _loadFavorites() async {
    try {
      _favorites = await localStorageService.loadFavorites();
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print("Error loading favorites: $e");
      }
    }
  }

  void clearSearch() {
    _books = [];
    _status = BookStateStatus.initial;
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
