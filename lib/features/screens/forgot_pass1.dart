import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/forgot_pass2.dart';

class ForgotPass1 extends StatefulWidget {
  const ForgotPass1({super.key});

  @override
  State<ForgotPass1> createState() => _ForgotPass1State();
}

class _ForgotPass1State extends State<ForgotPass1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 20,),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back_ios,color: AppColors.text,size: 20,)),
                Text('Forget Password',style: TextStyle(
                  color: AppColors.text,fontSize: 16,fontWeight: FontWeight.bold
                ),)
              ],
            ),
            SizedBox(height: 30,),
            Image.asset('asetimage/forgot_pic.png',height: 252.3,width: 326,),
          
            Text('Enter the email address associatd with\n                        your account',style: TextStyle(
              color: AppColors.text,fontSize: 16,fontWeight: FontWeight.bold
            ),),

            Text('We will email you a link to reset your password',style: TextStyle(
              color: AppColors.grey,fontSize: 14,fontWeight: FontWeight.w600
            ),),
            SizedBox(height: 10,),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Email',
                hintStyle: TextStyle(color: AppColors.grey),
                border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                  color: AppColors.grey,width: 1,
        
                ), ),
                prefixIcon: Icon(Icons.mail_outline,color: AppColors.grey,)
              ),
            ),
            SizedBox(height: 20,),
            InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPass2(),));
              },
              child: Container(
                height: 49,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.orenge
                ),
                child: Center(
                  child: Text('Send instruction',style: TextStyle(
                    color: AppColors.bgcolor,fontSize: 30,fontWeight: FontWeight.w800
                  ),),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}