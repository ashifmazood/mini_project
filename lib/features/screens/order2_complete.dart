import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class Order2Complete extends StatefulWidget {
  const Order2Complete({super.key});

  @override
  State<Order2Complete> createState() => _Order2CompleteState();
}

class _Order2CompleteState extends State<Order2Complete> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: ListView.builder(
          itemCount: 3,
          physics: AlwaysScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          itemBuilder:(context, index) {
          return  Column(
            children: [
              
              Container(
                          height: 120,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),color: AppColors.offwhite
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  height: 100,
                                  width: 146,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                                  image: DecorationImage(image: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf7zvuz1jw97PPUGB5aK40TF6pznqlY4ihMg&s')
                                  ,fit: BoxFit.fill
                                  )
                                  ),
                                ),
                                
                                Column(crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('Steak',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text),),
                                    SizedBox(height: 10,),
                                    Text('Slice Of Meat',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.grey),)
                                  ],
                                ),
                                SizedBox(width: 10,),
                            
                                Column(crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset('asetimage/paid.png',height: 20,width: 20,),
                                        SizedBox(width: 5,),
                                        Text('230',style: TextStyle(fontSize: 15.5,fontWeight: FontWeight.w800,color: AppColors.text),)
                                      ],
                                    ),
                                    Icon(Icons.check_circle_outline_rounded,color: Color(0xFF00FF1E),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
        
                        SizedBox(height: 20,),
            ],
          );
        },),
      ),
    );
  }
}