import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class Order3Cancelled extends StatefulWidget {
  const Order3Cancelled({super.key});

  @override
  State<Order3Cancelled> createState() => _Order3CancelledState();
}

class _Order3CancelledState extends State<Order3Cancelled> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text('No Order',style: TextStyle(
              fontSize: 20,color: AppColors.text,fontWeight: FontWeight.w600
            ),),
          )
        ],
      ),
    );
  }
}