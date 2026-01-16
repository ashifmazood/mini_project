import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/forgot_pass3.dart';

class ForgotPass2 extends StatefulWidget {
  const ForgotPass2({super.key});

  @override
  State<ForgotPass2> createState() => _ForgotPass2State();
}

class _ForgotPass2State extends State<ForgotPass2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(height: 10,),
                Image.asset('asetimage/forgot_pic2.png',height: MediaQuery.of(context).size.height*0.5,width: 345,),
                SizedBox(height: 10,),
                Text('Check Your Email Address',style: TextStyle(
                  color: AppColors.text,fontSize: 16,fontWeight: FontWeight.w600,
                ),),
                SizedBox(height: 14,),
                Text('We have send a password recover instrution to\n                               your email',
                style: TextStyle(
                  color: AppColors.grey,fontSize: 14,fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 46,),
                 InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPass3(),));
                  },
                   child: Container(
                    height: 49,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.orenge
                    ),
                    child: Center(
                      child: Text('Open Your Email',style: TextStyle(
                        color: AppColors.bgcolor,fontSize: 25,fontWeight: FontWeight.w800
                      ),),
                    ),
                                 ),
                 ),
                SizedBox(height:10,),
                Text('Skip i will confirm Later',style: TextStyle(
                  color: AppColors.grey,fontSize: 14,fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 20,),
                Text('Do not receive the email? check your spam filter',style: TextStyle(
                  color: AppColors.grey,fontSize: 12,fontWeight: FontWeight.w700,
                ),),Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('or',style: TextStyle(
                  color: AppColors.grey,fontSize: 12,fontWeight: FontWeight.w700,
                ),),
                Text('trying another email address',style: TextStyle(
                  color: AppColors.orenge,fontSize: 12,fontWeight: FontWeight.w700,
                ),),
            
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}