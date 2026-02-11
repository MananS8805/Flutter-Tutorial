import 'package:flutter/material.dart';
import 'package:semester6mad/main.dart';

class ImagesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: Text('Images')),
      body: Center(
        child: Column(
          children: [
            Image(
              image: NetworkImage(
                "https://www.w3schools.com/w3css/img_lights.jpg",
              ),
            ),
            Image.asset("assets/images/ferrari.jpg"),
          ],
        ),
      ),
    );
  }
}
