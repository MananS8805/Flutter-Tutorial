import 'package:flutter/material.dart';
import 'package:semester6mad/pages/practiseQuestion2.dart';
import 'package:semester6mad/pages/addbook.dart';

class Viewinventory extends StatelessWidget {
  final List<Book> books;
  const Viewinventory({Key? key, required this.books}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text("View Inventory")),
      body: books.isEmpty
          ? Center(child: Text("No books in inventory!"))
          : ListView.builder(
              itemBuilder: (context, index) {
                final book = books[index];
                return ListTile(
                  title: Text(book.title),
                  subtitle: Text(
                    "Author: ${book.author} | Price: \$${book.price.toStringAsFixed(2)}",
                  ),
                );
              },
              itemCount: books.length,
            ),
    );
  }
}
