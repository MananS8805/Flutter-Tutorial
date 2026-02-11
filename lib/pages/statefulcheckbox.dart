import 'package:flutter/material.dart';
import 'package:semester6mad/main.dart';

class StatefulPageCheckbox extends StatefulWidget {
  const StatefulPageCheckbox({super.key});

  @override
  State<StatefulPageCheckbox> createState() => _StatefulPageCheckboxState();
}

class _StatefulPageCheckboxState extends State<StatefulPageCheckbox> {
  bool option1 = false;
  bool option2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(title: const Text('Stateful Checkbox Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            CheckboxListTile(
              title: const Text('Option 1'),
              value: option1,
              onChanged: (bool? value) {
                setState(() {
                  option1 = value!;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Option 2'),
              value: option2,
              onChanged: (bool? value) {
                setState(() {
                  option2 = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
