import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/splash2.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orenge,
      body: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) =>Splash2() ));
        },
        child: SizedBox(
          height: double.infinity,
          width: double.infinity,
        ))
      
    );
  }
}