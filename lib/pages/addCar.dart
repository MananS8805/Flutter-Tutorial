import 'dart:math';

import 'package:flutter/material.dart';
import 'package:semester6mad/pages/practiseQuestion5.dart';

class AddCar extends StatefulWidget {
  @override
  State<AddCar> createState() => _AddCarState();
}

class _AddCarState extends State<AddCar> {
  final TextEditingController modelNameController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController imagePathController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Appdrawer(),
      appBar: AppBar(
        title: Text('Add Car'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Practisequestion5()),
              );
            },
            icon: Icon(Icons.arrow_back),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: modelNameController,
                  decoration: InputDecoration(labelText: 'Model Name'),
                ),
                TextFormField(
                  controller: companyNameController,
                  decoration: InputDecoration(labelText: 'Company Name'),
                ),
                TextField(
                  controller: priceController,
                  decoration: InputDecoration(labelText: 'Price'),
                  keyboardType: TextInputType.number,
                ),
                TextFormField(
                  controller: imagePathController,
                  decoration: InputDecoration(labelText: 'Image Path'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    try {
                      if (_formKey.currentState!.validate()) {
                        // Process the input data and add the car to the showroom
                        String modelName = modelNameController.text;
                        String companyName = companyNameController.text;
                        double price =
                            double.tryParse(priceController.text) ?? 0.0;
                        String imagePath = 'assets/' + imagePathController.text;

                        Garage newCar = Garage(
                          model_name: modelName,
                          company_name: companyName,
                          price: price,
                          imagePath: imagePath,
                        );

                        setState(() {
                          showroom.add(newCar);
                          print(
                            'Car added: ${newCar.model_name}, ${newCar.company_name}, \$${newCar.price}, Image: ${newCar.imagePath}',
                          );
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Car added successfully!')),
                        );
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: ${e.toString()}')),
                      );
                    }
                  },
                  child: Text('Add Car'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
