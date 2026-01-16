import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/frontscreen.dart';

class Splash2 extends StatefulWidget {
  const Splash2({super.key});

  @override
  State<Splash2> createState() => _Splash2State();
}

class _Splash2State extends State<Splash2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orenge,
      body: Center(
        child: SingleChildScrollView(
          child: InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Frontscreen(),));
            },
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: Image.asset('asetimage/front pic.png')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}