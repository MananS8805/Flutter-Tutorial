import 'package:flutter/material.dart';
import 'package:semester6mad/main.dart';

class Buttons extends StatelessWidget {
  const Buttons({super.key});

  @override
  Widget build(BuildContext context) {
    bool? value;
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                print("Elevated Button Pressed");
              },
              child: const Text('Elevated Button'),
            ),
            FloatingActionButton(
              onPressed: () {
                print("Floating Action Button Pressed");
              },
              child: const Text('Floating action Button'),
            ),
            TextButton(
              onPressed: () {
                print("Text Button Pressed");
              },
              child: const Text('Text Button'),
            ),
            IconButton(
              onPressed: () {
                print("Icon Button Pressed");
              },
              icon: const Icon(Icons.favorite),
            ),
            CheckboxListTile(
              title: const Text("Checkbox Label"),
              value: value, // A boolean variable in your State class
              onChanged: (bool? newValue) {
                // Handle checkbox state change
                value = newValue;
                print("Checkbox value: $value");
              },
              controlAffinity:
                  ListTileControlAffinity.leading, // Moves checkbox to the left
            ),
          ],
        ),
      ),
    );
  }
}
