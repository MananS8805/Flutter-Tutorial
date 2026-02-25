import 'package:flutter/material.dart';
import 'package:semester6mad/pages/practiseQuestion1.dart';

class Calculationscreen extends StatefulWidget {
  _CalculationscreenState createState() => _CalculationscreenState();
}

class _CalculationscreenState extends State<Calculationscreen> {
  final _searchController = TextEditingController();
  Employee? _foundEmployee;
  double _grossSalary = 0.0;

  void _calculate() {
    final emp = employeeDatabase.firstWhere(
      (employee) => employee.id == _searchController.text,
      orElse: () => Employee("", "", "", 0.0),
    );

    if (emp.id != '') {
      double hraPer, taPer;
      double basic = emp.basicSalary;

      if (basic > 15000) {
        hraPer = 0.12;
        taPer = 0.14;
      } else if (basic >= 8000) {
        hraPer = 0.10;
        taPer = 0.08;
      } else {
        hraPer = 0.07;
        taPer = 0.07;
      }

      setState(() {
        _foundEmployee = emp;
        _grossSalary = basic + (basic * hraPer) + (basic * taPer);
      });
    } else {
      setState(() {
        _foundEmployee = null;
        _grossSalary = 0.0;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Employee not found!")));
    }
    ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculation Screen")),
      body: Container(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _searchController,
                decoration: InputDecoration(labelText: "Enter Employee ID"),
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: _calculate,
                child: Text("Calculate Gross Salary"),
              ),
              SizedBox(height: 16.0),
              if (_foundEmployee != null)
                Text("Found Employee: ${_foundEmployee!.name}"),
              if (_foundEmployee != null)
                Text("Gross Salary: ${_grossSalary.toStringAsFixed(2)}"),
            ],
          ),
        ),
      ),
    );
  }
}
