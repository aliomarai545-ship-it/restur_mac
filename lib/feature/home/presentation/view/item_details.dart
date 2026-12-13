import 'package:flutter/material.dart';
import 'package:restur_mac/feature/home/presentation/models/item_models.dart';
import 'package:restur_mac/feature/home/presentation/widget/add_remov.dart';
import 'package:restur_mac/feature/home/presentation/widget/chek_box.dart';
import 'package:restur_mac/feature/home/presentation/widget/widget_buttom.dart';
import 'package:restur_mac/shared/styles/manger_styles.dart';

class ItemDetails extends StatefulWidget {
  final ItemModels item;
  
  const ItemDetails({super.key, required this.item, });

  @override
  State<ItemDetails> createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
  int selectedCount = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffF7F1EA),
        actions: [Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(Icons.favorite_border),
        )],
        title: Text(widget.item.title),
        

      ),
      body:  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Image.asset(
      widget.item.image,
      width: double.infinity,
      height: 250,
      fit: BoxFit.cover,
    ),
    Padding(
      padding: const EdgeInsets.only(left: 20,top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.item.title,style: MangerStyles.textstyle30,),
          Row(
            children: [
              Container(
                 decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: Color(0xffE5DCD5)
                 ),
                child: Row(
                  children: [
                    Icon(Icons.star,color: Colors.orange,),
                    Text(widget.item.rate.toString()),
                    SizedBox(width: 10,),
                    Text(widget.item.countRate)
                  ],
                )),
              
              SizedBox(width: 20,),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xffE5DCD5)
                 ),
                child: Text('${widget.item.dataTime}  min'))
            ],
          ),
          SizedBox(height: 10,),
          Text('\$ ${widget.item.price.toString()}',style: MangerStyles.textstyle18,),
          Text(widget.item.description ,style: MangerStyles.textstyle12,),
          SizedBox(height: 20,),
           ContanerAddAndRemove(
      item: widget.item,
      onCountChanged: (value) {
        setState(() {
          selectedCount = value;
        });
      },
    ),
          SizedBox(height: 20,),
          Text('Add-Ons',style: MangerStyles.textstyle16,),
          CheckBox(),
          SizedBox(height: 20,),
          Center(child:  WidgetButtom(
      item: widget.item,
      count: selectedCount,
    ),)

          

          
        ],
      ),
    
    )
  ],
),
    );
  }
}