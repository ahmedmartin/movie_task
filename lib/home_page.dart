

import 'package:clean_architecture_posts_app/favorite/presentation/pages/favorite_page.dart';
import 'package:clean_architecture_posts_app/popular/presentation/pages/popular_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomePage();
  }
}

class _HomePage extends State<HomePage>{
  
  int _selectedIndex = 0;

  static  final List<Widget> _pages = <Widget>[
  const PopularPage(),
  
  const FavoritePage(),
  
];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
    items: const <BottomNavigationBarItem>[
      BottomNavigationBarItem(
        icon: Icon(Icons.search,),
        label: 'Popular',
      ),
      
      BottomNavigationBarItem(
        icon: Icon(Icons.favorite_border, ),
        label: 'Favorites',
      ),
      
    ],
    currentIndex: _selectedIndex, //New
  onTap: _onItemTapped, 
  ),
    );
  }


  void _onItemTapped(int index) {
  setState(() {
    _selectedIndex = index;
  });
}

}