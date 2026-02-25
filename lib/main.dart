import 'package:flutter/material.dart';
import 'package:semester6mad/pages/images.dart';
import 'package:semester6mad/pages/stateful.dart';
import 'package:semester6mad/pages/statefulcheckbox.dart';
import 'package:semester6mad/pages/practiseQuestion1.dart';
import 'package:semester6mad/pages/practiseQuestion2.dart';
import 'package:semester6mad/pages/PractiseQuestion3.dart';
import 'package:semester6mad/pages/PractiseQuestion4.dart';
import 'package:semester6mad/pages/PractiseQuestion5.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// Global list to store student data (List of Lists)
List<List<String>> list_Students = [];

// Reusable Drawer Widget
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});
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
              MaterialPageRoute(builder: (c) => const HomePage()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person_add),
            title: const Text("Learn Images"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => ImagesPage()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text("Learn Stateful Widgets"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => const StatefulPage()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.check_box),
            title: const Text("Learn Stateful Checkbox"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => const StatefulPageCheckbox()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text("Practice Question 1"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => const Entrykeys()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text("Practice Question 2"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => PractiseQuestion2()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text("Practice Question 3"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => Practisequestion3()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text("Practice Question 4"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => Practisequestion4()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text("Practice Question 5"),
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => Practisequestion5()),
            ),
          ),
        ],
      ),
    );
  }
}

// 1. Home Page
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text(
          "Welcome to MADL Study Guide  App . Look for all the topics in the app drawer to se what you wish to learn",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
