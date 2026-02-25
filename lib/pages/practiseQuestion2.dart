import 'package:flutter/material.dart';
import 'package:semester6mad/pages/addbook.dart';
import 'package:semester6mad/pages/viewInventory.dart';

class PractiseQuestion2 extends StatefulWidget {
  @override
  _PractiseQuestion2State createState() => _PractiseQuestion2State();
}

class Book {
  final String title;
  final String author;
  final double price;

  Book({required this.title, required this.author, required this.price});
}

List<Book> bookList = [];

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              "Menu",
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Home"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => PractiseQuestion2()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.add),
            title: const Text("Addbook"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => practise2p1(books: bookList)),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.inventory),
            title: const Text("View Inventory"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => Viewinventory(books: bookList)),
            ),
          ),
        ],
      ),
    );
  }
}

class _PractiseQuestion2State extends State<PractiseQuestion2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text('Practise Question 2')),
      body: Center(child: Text('This is Practise Question 2 Home Page')),
    );
  }
}
