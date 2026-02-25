import 'package:flutter/material.dart';
// Ensure this import points to where your global 'globalCart' and 'Product' class are defined
import 'package:semester6mad/pages/PractiseQuestion3.dart';

class Addproduct extends StatefulWidget {
  @override
  _AddproductState createState() => _AddproductState();
}

class _AddproductState extends State<Addproduct> {
  final _formKey = GlobalKey<FormState>();
  final _itemController = TextEditingController();
  final _priceController = TextEditingController();

  void _addItemToGlobalCart() {
    if (_formKey.currentState!.validate()) {
      try {
        // Accessing the GLOBAL list directly
        Cart.add(
          product(
            item: _itemController.text,
            price: double.parse(_priceController.text),
          ),
        );

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Item added to cart!")));

        // Clear fields after adding
        _itemController.clear();
        _priceController.clear();

        // Optional: Navigate back to the shopping page
        // Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Invalid price format")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add New Product"),
        actions: [
          IconButton(
            onPressed: () => {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (c) => Practisequestion3()),
              ),
            },
            icon: Icon(Icons.home),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _itemController,
                decoration: const InputDecoration(labelText: "Product Name"),
                validator: (value) =>
                    value!.isEmpty ? "Enter product name" : null,
              ),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? "Enter price" : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _addItemToGlobalCart,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                ),
                child: const Text("Add to Cart"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
