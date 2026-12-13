/* 
import 'package:flutter/material.dart';

class TabBar extends StatefulWidget {
  const TabBar({super.key, required List<Tab> tabs});

  @override
  State<TabBar> createState() => _TabBarState();
}

class _TabBarState extends State<TabBar> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: 5,

     child: Scaffold(
      body: Column(
        children: [
          TabBar(
            tabs:[
              Tab(text: 'All',),
              Tab(text: 'Burgers',),
              Tab(text: 'Pizza',),
              Tab(text: 'Pasta',),
              Tab(text: 'Salads',),
              
              
            ],
            
          ),
          Expanded(
            child: TabBarView(
              children: 
              Center(child: Text('All')),
              Text('Burgers'),
              Text('Pizza'),
              Text('Pasta'),
              Text('Salads'),
              
              ),
          )
        ],
      ),
     ));
  }
} */