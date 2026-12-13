import 'package:flutter/material.dart';

class WidgetTextField extends StatelessWidget {
  const WidgetTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
         prefixIcon: Icon(Icons.search),
         
         filled: true,
    fillColor: Color(0xffEFF1F3),
       enabledBorder: OutlineInputBorder(
        borderRadius:BorderRadius.circular(10), 
        borderSide: BorderSide(
          width: 0.5,
          color: Colors.grey)),
        hintText: 'Search dishes...',
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(width: 0.5))
      ),
    );
  }
}