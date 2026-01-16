import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/forgot_pass4.dart';

class ForgotPass3 extends StatefulWidget {
  const ForgotPass3({super.key});

  @override
  State<ForgotPass3> createState() => _ForgotPass3State();
}

class _ForgotPass3State extends State<ForgotPass3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height: 10,),
              Image.asset('asetimage/amico.png',height:MediaQuery.of(context).size.height*0.5,width: 390,),
              SizedBox(height: 10,),
              Text('OTP Verification',style: TextStyle(
                color: AppColors.text,fontSize: 16,fontWeight: FontWeight.w700
              ),),
              SizedBox(height: 10,),
              Text('Enter OTP send to Your email',style: TextStyle(
                color: AppColors.grey,fontSize: 15,fontWeight: FontWeight.w500
              ),),
              SizedBox(height: 20,),
          
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: TextField(
                      onChanged: (value) {
                        if (value.length==1){
                          FocusScope.of(context).nextFocus();
                        }
                      },
                      style: Theme.of(context).textTheme.headlineMedium,
                      decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                  color: AppColors.text,width: 1,
          
                ), ),
                
              ),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              inputFormatters: [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly
              ],
            ),
                    ),
                    SizedBox(width: 10,),
          
                    SizedBox(
                    height: 60,
                    width: 60,
                    child: TextField(
                      onChanged: (value) {
                        if (value.length==1){
                          FocusScope.of(context).nextFocus();
                        }
                      },
                      style: Theme.of(context).textTheme.headlineMedium,
                      decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                  color: AppColors.text,width: 1,
          
                ), ),
                
              ),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              inputFormatters: [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly
              ],
            ),
                    ),
                     SizedBox(width: 10,),
                    SizedBox(
                    height: 60,
                    width: 60,
                    child: TextField(
                      onChanged: (value) {
                        if (value.length==1){
                          FocusScope.of(context).nextFocus();
                        }
                      },
                      style: Theme.of(context).textTheme.headlineMedium,
                      decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                  color: AppColors.text,width: 1,
          
                ), ),
                
              ),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              inputFormatters: [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly
              ],
            ),
                    ),
                     SizedBox(width: 10,),
                    SizedBox(
                    height: 60,
                    width: 60,
                    child: TextField(
                      onChanged: (value) {
                        if (value.length==1){
                          FocusScope.of(context).nextFocus();
                        }
                      },
                      style: Theme.of(context).textTheme.headlineMedium,
                      decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                  color: AppColors.text,width: 1,
          
                ), ),
                
              ),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              inputFormatters: [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly
              ],
            ),
                    ),
          
                    
                  
                ],
              ),
              SizedBox(height: 20,),
              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPass4(),));
                },
                child: Container(
                    height: 49,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.orenge
                    ),
                    child: Center(
                      child: Text('Verify',style: TextStyle(
                        color: AppColors.bgcolor,fontSize: 25,fontWeight: FontWeight.w800
                      ),),
                    ),
                 ),
              ),
               SizedBox(height: 10,),
               Row(mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Text('Don’t received the OTP?',style: TextStyle(
                    color: AppColors.grey,fontSize: 14,fontWeight: FontWeight.bold,
                  ),),
                  Text('Resend',style: TextStyle(
                    color: AppColors.orenge,fontSize: 14,fontWeight: FontWeight.bold,
                  ),),
          
                 ],
               )
            ],
          ),
        ),
      ),
    );
  }
}