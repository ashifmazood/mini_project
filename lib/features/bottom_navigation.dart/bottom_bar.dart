import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

import 'package:mini_project/features/screens/mainScreens/cart.dart';
import 'package:mini_project/features/screens/mainScreens/favorate.dart';
import 'package:mini_project/features/screens/mainScreens/home_screen.dart';
import 'package:mini_project/features/screens/mainScreens/profile.dart';
import 'package:mini_project/features/screens/mainScreens/search.dart';


class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _crrunt_index=0;
  final List<Widget> screens=[
   //Container(color: Colors.amber,),
   HomeScreen(),
    SearchBarScreen(),
    Favorate(),
    Cart(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_crrunt_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _crrunt_index,
        onTap: (index) {
          setState(() {
            _crrunt_index=index;
          });
        },
        selectedItemColor: AppColors.orenge,
        unselectedItemColor: AppColors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home,),
            label: 'Home'),

            BottomNavigationBarItem(icon: Icon(Icons.search_outlined),
            label: 'Search'
            ),
            BottomNavigationBarItem(icon: Icon(Icons.favorite_border),
            label: 'Favorate'
            ),
            BottomNavigationBarItem(icon:Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
             ),
             BottomNavigationBarItem(icon: Icon(Icons.person_2_outlined),
             label: 'Profile'
             )

        ],
        ),

    );
  }
}