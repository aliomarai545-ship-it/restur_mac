
import 'package:flutter/material.dart';
import 'package:restur_mac/feature/explore/explore.dart';
import 'package:restur_mac/feature/home/presentation/view/home_view.dart';
import 'package:restur_mac/feature/orders/orders.dart';
import 'package:restur_mac/feature/profile/profile.dart';


class ButtomNavigatorBar extends StatefulWidget {
  const ButtomNavigatorBar({super.key});

  @override
  State<ButtomNavigatorBar> createState() => _ButtomNavigatorBarState();
}

class _ButtomNavigatorBarState extends State<ButtomNavigatorBar> {
int currentIndex =0;

  final List<Widget>pages=[
    HomeView(),
    Explore(),
    Orders(),
    Profile(),
  ];
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body:pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
              currentIndex: currentIndex,onTap: (index) {
                setState(() {
                  currentIndex=index;
                });
              },
        items: [
      BottomNavigationBarItem(
        icon: Icon(Icons.home_outlined,color: Colors.orange,size: 30,),
        label: 'Home',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.explore,color: Colors.orange,size: 30,),
        label: 'Favorite',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.menu,color: Colors.orange,size: 30,),
        label: 'Cart',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person_outline_sharp,color: Colors.orange,size: 30,),
        label: 'Profile',
      ),
        ],
      ),
    );
  }
}