import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/frontscreen2.dart';
import 'package:mini_project/features/screens/sigin_screen.dart';

class Frontscreen extends StatefulWidget {
  const Frontscreen({super.key});

  @override
  State<Frontscreen> createState() => _FrontscreenState();
}

class _FrontscreenState extends State<Frontscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 10,),
            Row(mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SiginScreen(),));
                  },
                  child: Text('Skip',style: TextStyle(color:AppColors.grey,fontSize: 18 ),))
              ],
            ),
           
            Image.asset('asetimage/amico.png',height: MediaQuery.of(context).size.height*0.5,width: double.infinity,),
           
            Center(child: Text('Explore A World Of Flavors',style: TextStyle(color:AppColors.text,fontSize: 24,fontWeight: FontWeight.w700 ),)),
          
            Center(
              child: Text('Enjoy Tasty Food To Never Miss Our \nDishes With Healthy Meals',
              style: TextStyle(
                color: AppColors.grey,fontSize: 18,fontWeight: FontWeight.w200
              ),),
            ),
            SizedBox(height:20,),
        
            
            Row(mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Frontscreen2(),));
                  },
                  child: Container(        
                    height: 51,
                    width: 158,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                    color: AppColors.orenge,
                    ),
                    child: Center(child: Text('Next',style: TextStyle(color: AppColors.bgcolor,fontSize: 30,fontWeight: FontWeight.w500),)),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}