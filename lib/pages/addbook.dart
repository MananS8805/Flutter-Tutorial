import 'package:flutter/material.dart';
import 'package:semester6mad/pages/practiseQuestion2.dart';

class practise2p1 extends StatefulWidget {
  final List<Book> books;
  practise2p1({Key? key, required this.books}) : super(key: key);
  @override
  _addbook createState() => _addbook();
}

class _addbook extends State<practise2p1> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _priceController = TextEditingController();

  void _addBook() {
    if (_formKey.currentState!.validate()) {
      try {
        setState(() {
          widget.books.add(
            Book(
              title: _titleController.text,
              author: _authorController.text,
              price: double.parse(_priceController.text),
            ),
          );
          _titleController.clear();
          _authorController.clear();
          _priceController.clear();
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Book added successfully!")),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Error: Please enter a valid price")),
        );
      }
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Book')),
      drawer: AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: 'Title'),
              ),
              TextFormField(
                controller: _authorController,
                decoration: InputDecoration(labelText: 'Author'),
              ),
              TextFormField(
                controller: _priceController,
                decoration: InputDecoration(labelText: 'Price'),
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _addBook, child: Text('Add Book')),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
