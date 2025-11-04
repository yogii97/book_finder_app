// presentation/screens/favorites_screen.dart
import 'package:book_finder/feature/find_book/providers/book_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BookProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Colors.deepPurple,
      ),
      body: provider.favorites.isEmpty
          ? const Center(
        child: Text("You haven't added any favorites yet."),
      )
          : ListView.builder(
        itemCount: provider.favorites.length,
        itemBuilder: (context, index) {
          final book = provider.favorites[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            elevation: 2,
            child: ListTile(
              leading: book.volumeInfo?.imageLinks?.thumbnail != null
                  ? Image.network(
                book.volumeInfo!.imageLinks!.thumbnail!,
                width: 50,
                height: 70,
                fit: BoxFit.cover,
              )
                  : const Icon(Icons.book, size: 50),
              title: Text(
                book.volumeInfo?.title ?? 'No title',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                book.volumeInfo?.authors?.join(', ') ?? 'Unknown Author',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => provider.toggleFavorite(book),
              ),
            ),
          );
        },
      ),
    );
  }
}
