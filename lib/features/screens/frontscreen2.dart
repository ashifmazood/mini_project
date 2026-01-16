import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/frontscreen3.dart';
import 'package:mini_project/features/screens/sigin_screen.dart';

class Frontscreen2 extends StatefulWidget {
  const Frontscreen2({super.key});

  @override
  State<Frontscreen2> createState() => _Frontscreen2State();
}

class _Frontscreen2State extends State<Frontscreen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    Navigator.push(context,  MaterialPageRoute(builder: (context) => SiginScreen(),));
                  },
                  child: Text('Skip',style: TextStyle(color:AppColors.grey,fontSize: 18 ),))
              ],
            ),
            Image.asset('asetimage/cuate.png',height:MediaQuery.of(context).size.height*0.5,width:double.infinity,),
    
            Text('Enjoy Tasty & Healthy Food',style: TextStyle(color:AppColors.text,fontSize: 23,fontWeight: FontWeight.w700),),
            Text('          We can offer many distinctive  \ninternational flavor with a modern touch \n   from hand of the most skilled chiefs',
            style: TextStyle(
              color: AppColors.grey,fontSize: 14,fontWeight: FontWeight.w500
            ),),

        SizedBox(height: 20,),
            
            Row(mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Frontscreen3(),));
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