import 'dart:convert';
import 'dart:io';

import 'package:book_finder/core/exceptions/custom_exception.dart';
import 'package:book_finder/core/network/api_config.dart';
import 'package:book_finder/feature/find_book/models/book_response_model.dart';
import 'package:http/http.dart' as http;

abstract class BookServiceBase {
  Future<BookResponse> searchBook(String searchItem);
}

class BookServiceImpl implements BookServiceBase {
  BookServiceImpl(this.httpClient);

  final http.Client httpClient;

  Future<BookResponse> searchBook(String searchItem) async {
    try {
      Uri uri = Uri.parse("${ApiConfig.baseUrl}/search?query=$searchItem");
      final response = await httpClient.get(uri);

      return _handleResponse(response);
    } on SocketException {
      throw FetchDataException(
          "No Internet connection. Please check your network.");
    } on HttpException {
      throw FetchDataException("Couldn't find the requested data.");
    } on FormatException {
      throw InvalidInputException("Bad response format from server.");
    } catch (e) {
      throw FetchDataException("Unexpected error occurred: $e");
    }
  }

  BookResponse _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        final json = jsonDecode(response.body);
        return BookResponse.fromJson(json);
      case 400:
        throw BadRequestException("Bad request");
      case 401:
      case 403:
        throw UnauthorisedException("Unauthorized access");
      case 500:
      default:
        throw FetchDataException(
            "Error occurred while communicating with server (StatusCode: ${response.statusCode})");
    }
  }
}
