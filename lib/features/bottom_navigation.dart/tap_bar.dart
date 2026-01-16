import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/order1_activite.dart';
import 'package:mini_project/features/screens/order2_complete.dart';
import 'package:mini_project/features/screens/order3_cancelled.dart';

class TapBarScreen extends StatefulWidget {
  const TapBarScreen({super.key});

  @override
  State<TapBarScreen> createState() => _TapBarScreenState();
}

class _TapBarScreenState extends State<TapBarScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: DefaultTabController(
          length: 3,
          child: Column(
            children: [
               SizedBox(height: 10,),
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios,size: 30,color:AppColors.orenge,)),
                           SizedBox(width: 20,),
                          Text('My Order',style: TextStyle(
                            fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                          ),)
                      ],
                    ),
                    SizedBox(height: 20,),
          
                    Container(
                      decoration: BoxDecoration(
                         color: AppColors.light_grey,
                         borderRadius: BorderRadius.circular(19)
                      ),
                      child: TabBar(
                        indicator: null,
                        labelColor: AppColors.orenge,
                        unselectedLabelColor: AppColors.grey,
                        tabs: [
                          Tab(text: 'Active',),
                          Tab(text: 'Completed',),
                          Tab(text: 'Cancelled',)
                        ]),
                    ),

                    SizedBox(height: 10,),
                                        
                       Expanded(
                    child: TabBarView(children: [
                      Order1Activite(),
                      Order2Complete(),
                      Order3Cancelled(),
                      
                    ]),
                                          ),
                      
                     
            ],
          ),
        ),
      ),
    );
  }
}