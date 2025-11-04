import 'package:book_finder/feature/find_book/providers/book_provider.dart';
import 'package:book_finder/feature/find_book/providers/local_fav_book_storage.dart';
import 'package:book_finder/feature/find_book/repo/book_repo.dart';
import 'package:book_finder/feature/find_book/screens/search_screen.dart';
import 'package:book_finder/feature/find_book/services/book_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => BookProvider(
              bookRepo: BookRepo(BookServiceImpl(http.Client())),
              localStorageService: LocalStorageService()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchScreen(),
    );
  }
}
