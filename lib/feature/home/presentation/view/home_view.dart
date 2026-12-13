import 'package:flutter/material.dart';
import 'package:restur_mac/feature/home/presentation/data/cart_data.dart';
import 'package:restur_mac/feature/home/presentation/view/my_cart.dart';
import 'package:restur_mac/feature/home/presentation/widget/card_dishes.dart';
import 'package:restur_mac/shared/styles/manger_styles.dart';
import 'package:restur_mac/shared/widget/widget_card_Photo.dart';
import 'package:restur_mac/shared/widget/widget_text_field.dart';

class HomeView extends StatefulWidget {
 
  
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 60,left: 15,right: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
                
            children: [
              Text('Good Morning',style: MangerStyles.textstyle18.copyWith(
                fontWeight: FontWeight.w900
              ),),
              Row(
                
                children: [
                  Icon(Icons.location_on_outlined,color: Colors.orange,),
                  Text('42 Maple Ave',style: MangerStyles.textstyle14,),
                  Spacer(),
                  Icon(Icons.notifications_none,color: Colors.orange,),
                  IconButton(onPressed: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>MyCart(itemss: CartData.myItems,))
          );
                  },
                   icon: Icon(Icons.shopping_cart_outlined,color: Colors.orange,))

                ],
              ),
              SizedBox(height: 15,),
              WidgetTextField(),
              WidgetCardPhoto(),
              CardDidhes(
                
              ),
                
            ],
          ),
        ),
      ),
    );
  }
}