import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/sigin_screen.dart';
import 'package:mini_project/features/screens/sign_up_screen.dart';

class ForgotPass5 extends StatefulWidget {
  const ForgotPass5({super.key});

  @override
  State<ForgotPass5> createState() => _ForgotPass5State();
}

class _ForgotPass5State extends State<ForgotPass5> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 10,),
            Image.asset('asetimage/forgotpic5.png',height:MediaQuery.of(context).size.height*0.5 ,width: 345,),
            SizedBox(height: 10,),
            Center(
              child: Text('Verified',style: TextStyle(
                color: AppColors.text,fontSize: 20,fontWeight: FontWeight.w700
              ),),
            ),
            Center(
              child: Text('Your Account has been\n   Verified Succesfuly',style: TextStyle(
                color: AppColors.grey,fontSize: 15,fontWeight:FontWeight.w500
              ),),
            ),
            SizedBox(height: 50,),
      
            InkWell(
              onTap: () {
                
              },
              child: Container(
                          height: 49,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColors.orenge
                          ),
                          child: Center(
                            child: InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => SiginScreen(),));
                              },
                              child: Text('Done',style: TextStyle(
                                color: AppColors.bgcolor,fontSize: 25,fontWeight: FontWeight.w800
                              ),),
                            ),
                          ),
                                       ),
            ),
          ],
        ),
      ),
    );
  }
}