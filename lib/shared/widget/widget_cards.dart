
import 'package:flutter/material.dart';

class WidgetCard extends StatelessWidget {
  final Text title;
  final Color cardColor;
  final Icon iconCard;
  
  const WidgetCard({ 
     required this.cardColor,
     required this.iconCard,
     required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 100,
          height: 100,
          child: Card(
            color: cardColor,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                iconCard,
                SizedBox(height: 18,),
                title,
              ],
            ),
          
          ),
          
        ),
      ],
    );
  }
}