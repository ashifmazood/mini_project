import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/forgot_pass5.dart';

class ForgotPass4 extends StatefulWidget {
  const ForgotPass4({super.key});

  @override
  State<ForgotPass4> createState() => _ForgotPass4State();
}

class _ForgotPass4State extends State<ForgotPass4> {
  bool isVisible2=true;
  bool isVisible=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height:10 ,),
              Image.asset('asetimage/forgot_pic4.png',height:MediaQuery.of(context).size.height*0.5,width: 345,),
                SizedBox(height: 20),
              Center(
                child: Text('Create New Password',style: TextStyle(
                  color: AppColors.text,fontSize: 20,fontWeight: FontWeight.bold
                ),),
              ),
              SizedBox(height: 2,),
              Text('Make sure that two Passoword are\n                    matched',style: TextStyle(
                color: AppColors.grey,fontSize: 15,fontWeight:FontWeight.w400
              ),),
              SizedBox(height: 10,),
              TextFormField(
              decoration: InputDecoration(
                hintText: 'New Password',
                hintStyle: TextStyle(color: AppColors.grey),
                border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                  color: AppColors.grey,width: 1,
        
                ), ),
                suffixIcon:  InkWell(
                  onTap: () {
                    setState(() {
                      isVisible=!isVisible;
                    });
                  },
                  child: Icon(isVisible?Icons.visibility_off:Icons.visibility,color: AppColors.grey,))
              ),
              obscureText: isVisible,
            ),
               
              SizedBox(height:10 ,),
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Confirm Password',
                hintStyle: TextStyle(color: AppColors.grey),
                border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                  color: AppColors.grey,width: 1,
        
                ), ),
                suffixIcon:  InkWell(
                  onTap: () {
                    setState(() {
                      isVisible2=!isVisible2;
                    });
                  },
                  child: Icon(isVisible2?Icons.visibility_off:Icons.visibility,color: AppColors.grey,))
              ),
              obscureText: isVisible2,
            ),
                  SizedBox(height:20 ,),
            Center(
              child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPass5(),));
                },
                child: Container(
                      height: 49,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.orenge
                      ),
                      child: Center(
                        child: Text('Create',style: TextStyle(
                          color: AppColors.bgcolor,fontSize: 25,fontWeight: FontWeight.w800
                        ),),
                      ),
                                   ),
              ),
            ),
            ],
          ),
        ),
      ),
    );
  }
}