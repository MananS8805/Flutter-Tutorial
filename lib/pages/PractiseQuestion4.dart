import 'package:flutter/material.dart';
import 'package:semester6mad/pages/addStudent.dart ';

class Practisequestion4 extends StatefulWidget {
  _Practisequestion4State createState() => _Practisequestion4State();
}

class Student {
  final String name;
  final double Grade;
  Student({required this.name, required this.Grade});
}

List<Student> students = [];

class _Practisequestion4State extends State<Practisequestion4> {
  double get averageGrade {
    if (students.isEmpty) return 0.0;
    double sum = students.fold(
      0,
      (previous, current) => previous + current.Grade,
    );
    return sum / students.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Practise Question 4")),
      body: students.isEmpty
          ? Column(
              children: [
                Center(child: Text("No students added yet")),
                ElevatedButton(
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (c) => AddStudent()),
                  ),
                  child: Text("Add Student"),
                ),
              ],
            )
          : Column(
              children: [
                Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.8,
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: Card.outlined(
                      child: ListView.builder(
                        itemCount: students.length,
                        itemBuilder: (context, index) {
                          final student = students[index];
                          return ListTile(
                            title: Text(student.name),
                            subtitle: Text("Grade: ${student.Grade}"),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                Text("Average Grade: ${averageGrade.toStringAsFixed(2)}"),

                ElevatedButton(
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (c) => AddStudent()),
                  ),
                  child: Text("Add Student"),
                ),
              ],
            ),
    );
  }
}
