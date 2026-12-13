import 'package:flutter/material.dart';
import 'package:restur_mac/shared/styles/manger_styles.dart';

class WidgetButtomm extends StatelessWidget {
  const WidgetButtomm({super.key});

  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xff4AB7B6)
    ),
      onPressed: (){},
     child: Text('Order Again',style: MangerStyles.textstyle12.copyWith(
      color: Colors.white
     ),));
  }
}