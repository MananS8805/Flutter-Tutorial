import 'package:flutter/material.dart';
import 'package:semester6mad/pages/PractiseQuestion4.dart';

class AddStudent extends StatefulWidget {
  _AddStudentState createState() => _AddStudentState();
}

class _AddStudentState extends State<AddStudent> {
  final _formkey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _gradeController = TextEditingController();

  void _saveStudent() {
    if (_formkey.currentState!.validate()) {
      try {
        students.add(
          Student(
            name: _nameController.text,
            Grade: double.parse(_gradeController.text),
          ),
        );
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Data added successfully")));
        _nameController.clear();
        _gradeController.clear();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Sorry couldnt save your request")),
        );
      }
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add student Data"),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Practisequestion4()),
            ),
            icon: Icon(Icons.home),
          ),
        ],
      ),
      body: Center(
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              Text("Add students data"),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(label: Text("Enter Name")),
              ),
              TextFormField(
                controller: _gradeController,
                decoration: InputDecoration(label: Text("Enter Grade")),
              ),
              IconButton(
                onPressed: _saveStudent,
                icon: Icon(Icons.save),
                padding: EdgeInsets.all(20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
