import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: TextButton.icon(
          onPressed: () {
            Navigator.pushNamed(context, "/location");
          },
          label: Text("Location", textAlign: TextAlign.justify),
          iconAlignment: IconAlignment.start,
          icon: Icon(Icons.location_on),
        ),
      ),
    );
  }
}
