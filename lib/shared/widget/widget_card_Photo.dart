import 'package:flutter/material.dart';
import 'package:restur_mac/shared/utlis/assets_data.dart';

class WidgetCardPhoto extends StatelessWidget {
  const WidgetCardPhoto({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: SizedBox(
              width: 355,
              height: 190,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Card(
                
                  margin: EdgeInsets.symmetric(vertical: 20,horizontal: 20),
                  
                  color: Colors.grey,
                  child:Image.asset(AssetsData.kHappyWeekend,
                  fit: BoxFit.fill,)
                );
                },
      
                
              ),
            ),
    );
  }
}