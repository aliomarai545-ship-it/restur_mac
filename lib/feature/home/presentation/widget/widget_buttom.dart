import 'package:flutter/material.dart';
import 'package:restur_mac/feature/home/presentation/data/cart_data.dart';
import 'package:restur_mac/feature/home/presentation/models/item_models.dart';
import 'package:restur_mac/shared/styles/manger_styles.dart';


class WidgetButtom extends StatefulWidget {
  final ItemModels item;
  const WidgetButtom({super.key, required this.item});

  @override
  State<WidgetButtom> createState() => _WidgetButtomState();
}

class _WidgetButtomState extends State<WidgetButtom> {
  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(style: ElevatedButton.styleFrom(
      maximumSize: Size(300, 60),
    
      backgroundColor: Color(0xffF97619)
    ),
      onPressed: (){
        CartData.myItems.add(widget.item);
        print(CartData.myItems.length);
      },
     child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
       children: [
        
         Text('Add to Cart - \$${widget.item.price} ',style: MangerStyles.textstyle12.copyWith(
          color: Colors.white
         ),),
       ],
     ));
  }
}