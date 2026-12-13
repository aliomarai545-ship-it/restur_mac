
import 'package:flutter/material.dart';
import 'package:restur_mac/feature/home/presentation/data/cart_data.dart';
import 'package:restur_mac/feature/home/presentation/models/item_models.dart';

class ContanerAddAndRemove extends StatefulWidget {
  final ItemModels item;
  const ContanerAddAndRemove({super.key, required this.item});

  @override
  State<ContanerAddAndRemove> createState() => _ContanerAddAndRemoveState();
}

class _ContanerAddAndRemoveState extends State<ContanerAddAndRemove> {
  int count = 1;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      decoration: BoxDecoration(
        border: Border.all(
    
    width: 0.4,
  ),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white
      ),
      child: Row(
        children: [
          IconButton(onPressed: (){
            CartData.myItems.add(widget.item);
            print(CartData.myItems.length);
            setState(() {
              if(count>1){
                count--;
              }
            });
          },
           icon: Icon(Icons.remove)),
            Text('$count'),
            IconButton(onPressed: (){
             CartData.myItems.add(widget.item);
            print(CartData.myItems.length);
              setState(() {
                count++;
              });
            },
           icon: Icon(Icons.add))
        ],

      ),
    );
  }
}