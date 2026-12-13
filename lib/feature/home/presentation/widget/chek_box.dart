
import 'package:flutter/material.dart';

class CheckBox extends StatefulWidget {
  const CheckBox({super.key});

  @override
  State<CheckBox> createState() => _CheckBoxState();
}

class _CheckBoxState extends State<CheckBox> {

  List<bool> isChecked = [false, false, false];

  List<String> options = [
    'Extra Cheddar',
    'Extra Bacon',
    'Extra Fries',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: List.generate(options.length, (index) {
    return Row(
      children: [
        Checkbox(
          activeColor: Colors.orange,
          value: isChecked[index],
          onChanged: (value) {
            setState(() {
              isChecked[index] = value!;
            });
          },
        ),
        Text(options[index]),
      ],
    );
  }),
);
  }
}