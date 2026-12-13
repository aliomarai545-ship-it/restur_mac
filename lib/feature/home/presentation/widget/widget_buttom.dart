import 'package:flutter/material.dart';
import 'package:restur_mac/feature/home/presentation/data/cart_data.dart';
import 'package:restur_mac/feature/home/presentation/models/item_models.dart';
import 'package:restur_mac/shared/styles/manger_styles.dart';


class WidgetButtom extends StatefulWidget {
  final ItemModels item;
  final int count;

  const WidgetButtom({
    super.key,
    required this.item,
    required this.count,
  });

  @override
  State<WidgetButtom> createState() => _WidgetButtomState();
}

class _WidgetButtomState extends State<WidgetButtom> {
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        maximumSize: const Size(300, 60),
        backgroundColor: const Color(0xffF97619),
      ),
      onPressed: () {
        CartData.additem(widget.item, widget.count);

        ScaffoldMessenger.of(context).showSnackBar(
          
          const SnackBar(content: Text('Added to Cart'),backgroundColor: Colors.orange,),
        );
      },
      child: Text(
        'Add to Cart - \$${widget.item.price}',
        style: MangerStyles.textstyle12.copyWith(
          color: Colors.white,
        ),
      ),
    );
  }
}