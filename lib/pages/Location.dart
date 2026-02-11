import 'package:flutter/material.dart';

class Location extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Location')),
      body: Center(
        child: TextButton.icon(
          onPressed: () {
            Navigator.pushNamed(context, "/home");
          },
          label: Text("Home"),
          icon: Icon(Icons.home),
        ),
      ),
    );
  }
}
