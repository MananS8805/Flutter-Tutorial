import 'package:flutter/material.dart';
import 'package:semester6mad/pages/addCar.dart';
import 'package:semester6mad/pages/viewCar.dart';

class Practisequestion5 extends StatefulWidget {
  @override
  State<Practisequestion5> createState() => _Practisequestion5State();
}

class Garage {
  String model_name;
  String company_name;
  double price;
  String imagePath;
  Garage({
    required this.model_name,
    required this.company_name,
    required this.price,
    required this.imagePath,
  });
}

List<Garage> showroom = [];

class Appdrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Text('Menu'),
            decoration: BoxDecoration(color: Colors.blue),
          ),
          ListTile(
            title: Text('Home'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: Text('Add cars'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => AddCar()),
              );
            },
          ),
          ListTile(
            title: Text('Showroom'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => ViewCar()),
              );
            },
          ),
          ListTile(
            title: Text('About Us'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

class _Practisequestion5State extends State<Practisequestion5> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Appdrawer(),
      appBar: AppBar(title: Text('Practise Question 5')),
      body: Center(
        child: Container(
          height: 200,
          width: 200,
          color: Colors.blue,
          child: Center(
            child: Text(
              'Autoworld Inventory System',
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
