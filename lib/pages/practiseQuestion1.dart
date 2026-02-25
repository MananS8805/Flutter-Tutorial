import 'package:flutter/material.dart';
import 'package:semester6mad/pages/CalculationScreen.dart';

class Entrykeys extends StatefulWidget {
  const Entrykeys({super.key});

  @override
  State<Entrykeys> createState() => _Entrykeystate();
}

class Employee {
  final String id;
  final String name;
  final String designation;
  final double basicSalary;

  Employee(this.id, this.name, this.designation, this.basicSalary);
}

List<Employee> employeeDatabase = [];

class _Entrykeystate extends State<Entrykeys> {
  final _formkey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _designationController = TextEditingController();
  final _basicSalaryController = TextEditingController();
  final _idcontroller = TextEditingController();

  void _saveEmployee() {
    if (_formkey.currentState!.validate()) {
      setState(() {
        employeeDatabase.add(
          Employee(
            _idcontroller.text,
            _nameController.text,
            _designationController.text,
            double.parse(_basicSalaryController.text),
          ),
        );
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Employee saved successfully!")));
      _formkey.currentState!.reset();
      _basicSalaryController.clear();
      _designationController.clear();
      _nameController.clear();
      _idcontroller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Entry Keys")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              TextFormField(
                controller: _idcontroller,
                decoration: const InputDecoration(labelText: "ID"),
              ),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "name"),
              ),
              TextFormField(
                controller: _designationController,
                decoration: const InputDecoration(labelText: "designation"),
              ),
              TextFormField(
                controller: _basicSalaryController,
                decoration: const InputDecoration(labelText: "basic salary"),
                keyboardType: TextInputType.number,
              ),
              ElevatedButton(
                onPressed: _saveEmployee,
                child: const Text("Save Employee"),
              ),
              OutlinedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Calculationscreen()),
                ),
                child: Text("Go to Calculation Screen"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
