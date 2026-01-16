import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class Favorate extends StatefulWidget {
  const Favorate({super.key});

  @override
  State<Favorate> createState() => _FavorateState();
}

class _FavorateState extends State<Favorate> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Favorite',style: TextStyle(
              color: AppColors.text,fontSize: 24,fontWeight: FontWeight.w600
            ),),
        
            Text('Below is a part of yur Loved Plates',style: TextStyle(
              fontSize: 14,color: AppColors.grey,fontWeight: FontWeight.w500
            ),),
            SizedBox(height: 15,),
            Expanded(
              child: ListView.separated(
                itemCount: 3,
                physics: AlwaysScrollableScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemBuilder:(context, index) {
                  return Container(
                    height: 120,
                    width: MediaQuery.of(context).size.width*0.9,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),color: AppColors.white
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
                                  SizedBox(width: 10,),
                                  Text('230',style: TextStyle(fontSize: 15.5,fontWeight: FontWeight.w800,color: AppColors.text),)
                                ],
                              ),
                              Icon(Icons.favorite_border,color: AppColors.reg,)
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                  
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 15,);
                },
                ),
            )
          ],
        ),
      ),
    );
  }
}