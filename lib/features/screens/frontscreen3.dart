import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/sigin_screen.dart';

class Frontscreen3 extends StatefulWidget {
  const Frontscreen3({super.key});

  @override
  State<Frontscreen3> createState() => _Frontscreen3State();
}

class _Frontscreen3State extends State<Frontscreen3> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            SizedBox(height:10 ,),
            Image.asset('asetimage/front3.png',height:MediaQuery.of(context).size.height*0.5,width: 291,),
            Center(child: Text('   Happy Dishes With Great \n         Express Delivery',style: TextStyle(color:AppColors.text,fontSize: 20,fontWeight: FontWeight.w700 ),)),
            Center(
              child: Text('Fast And Easy Food Delivery From The Best\n                      Roads Near You',
              style: TextStyle(
                color: AppColors.grey,fontSize: 14,fontWeight: FontWeight.w500
              ),),
            ),
            SizedBox(height: 20,),
        
            
            Row(mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SiginScreen(),));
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