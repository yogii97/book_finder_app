class ApiConfig {
  static const String baseUrl = 'https://www.googleapis.com/books/v1';

  static String searchBook(String queryItem) {
    return '$baseUrl/volumes/?q=$queryItem';
  }
}
