import 'package:flutter/material.dart';
import 'package:restur_mac/shared/widget/buttom_navigator_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
       scaffoldBackgroundColor: Color(0xffF7F1EA) 
      ),
      debugShowCheckedModeBanner: false,
      home: ButtomNavigatorBar(),
    );
  }
}
