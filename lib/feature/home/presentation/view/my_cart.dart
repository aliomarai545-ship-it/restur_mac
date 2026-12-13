import 'package:flutter/material.dart';
import 'package:restur_mac/feature/home/presentation/data/cart_data.dart';
import 'package:restur_mac/feature/home/presentation/models/item_models.dart';
import 'package:restur_mac/feature/home/presentation/view/home_view.dart';
import 'package:restur_mac/shared/styles/manger_styles.dart';

class MyCart extends StatefulWidget {
  final List<ItemModels> itemss;

  const MyCart({super.key, required this.itemss});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
    
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context,
          MaterialPageRoute(builder: (context)=>HomeView()));
        }, 
        icon: Icon(Icons.arrow_back_ios)),
        backgroundColor: Color(0xffF7F1EA),
        title: Center(child: Text('My Cart')),
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: CartData.myItems.length,
          itemBuilder: (context, index) {
            final item =CartData.myItems[index];
            return Column(
            children: [
              
              Card(
                color: Colors.white,
                child:Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: Image.asset(item.items.image,
                        width: 120,
                        
                        ),
                      ),
                      SizedBox(width: 12,),
                      Column(
                        children: [
                          Text(item.items.title,style: MangerStyles.textstyle16,),
                          Text('\$ ${item.items.price.toString()}',style: MangerStyles.textstyle14,),
                           Text(
  'Quantity: ${item.count}',
  style: MangerStyles.textstyle14,
)
                        ],
                      ),
                      Spacer(),
                       IconButton(
              onPressed: () {
                setState(() {
                  CartData.myItems.removeAt(index);
                });
              },
              icon: Icon(
                Icons.delete_forever_rounded,
                color: Colors.orange,
              ), )  
                    ],
                  ),
                ) ,
              )
              
            ],
          );
          },
           
        ),
      ),
    );
  }
}