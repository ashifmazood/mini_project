import 'package:flutter/material.dart';
import 'package:mini_project/features/bottom_navigation.dart/bottom_bar.dart';
import 'package:mini_project/features/screens/mainScreens/home_screen.dart';
import 'package:mini_project/features/screens/payment_sucses.dart';
import 'package:mini_project/features/screens/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home:Splash()
    // home:HomeScreen  ()
   // home: BottomBar(),
    );
  }
}

