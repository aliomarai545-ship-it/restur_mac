
import 'package:flutter/material.dart';
import 'package:restur_mac/feature/home/presentation/models/item_models.dart';
import 'package:restur_mac/feature/home/presentation/view/item_details.dart';
import 'package:restur_mac/shared/styles/manger_styles.dart';

class CardDidhes extends StatelessWidget {
  const CardDidhes({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      controller: ScrollController(),
      shrinkWrap: true,
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 5,
        childAspectRatio: 0.72,


      ),
      itemBuilder: (context, index) {
        return InkWell(
          
          onTap: () =>
           Navigator.push(context, MaterialPageRoute(builder: (context) => ItemDetails(item: items[index]),)),
          child: Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10),
                        child: Image.asset(
                          items[index].image,fit: BoxFit.contain,),
                      ),
                    ),
                  ),
                  Text(items[index].title,style: MangerStyles.textstyle16),
                  Row(
                    children: [
                      Icon(Icons.star,color: Colors.orange,),
                      Text(items[index].rate.toString(),style: MangerStyles.textstyle14,),
                      
                    ],
                  ),
                  Row(
                    children: [
                      Text('\$ ${items[index].price.toString()}',style: MangerStyles.textstyle14,),
                      Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(20,30),
                          
                          backgroundColor: Colors.orange
                        ),
                        onPressed: (){},
                       child: Icon(Icons.add,
                       
                       color: Colors.white,))
                    ],
                  ),
                  
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}