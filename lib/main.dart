import 'package:flutter/material.dart';

void main() {
  runApp(const MyBookApp());
}

class MyBookApp extends StatelessWidget {
  const MyBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Book List',
      home: BookList(),
    );
  }
}

class Book {
  final String title;
  final String author;

  Book({
    required this.title,
    required this.author,
  });
}

class BookList extends StatefulWidget {
  const BookList({super.key});

  @override
  State<BookList> createState() => _BookListState();
}

class _BookListState extends State<BookList> {

  final List<Book> _books = [
    Book(title: "The 3 mistakes of my life", author: "Chetan bhagat"),
    Book(title: "It Happens for a Reason", author: "Preeti Shenoy"),
    Book(title: "My last confession", author: "Helen Fitzgerald"),
    Book(title: "Maranu vacha hridhayam", author: "Divya Valayuthan")
  ];

  void _addBook() {
    setState(() {
      _books.add(
        Book(
          title: "New Book ${_books.length + 1}",
          author: "Unknown Author",
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book List"),
      ),
      body: ListView.builder(
        itemCount: _books.length,
        itemBuilder: (context, index) {
          final book = _books[index];

          return ListTile(
            title: Text(book.title),
            subtitle: Text(book.author),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        child: const Icon(Icons.add),
      ),
    );
  }
}