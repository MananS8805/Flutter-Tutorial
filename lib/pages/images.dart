import 'dart:io' show File;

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
            Image.asset("assets/ferrari.jpeg"),
            Image.file(
              File(
                "C:\\Users\\manan\\Desktop\\temp\\Screenshot 2026-02-11 010633.png",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
