import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/forgot_pass1.dart';
import 'package:mini_project/features/screens/mainScreens/home_screen.dart';
import 'package:mini_project/features/screens/sigin_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
   bool isVisible2=true;
  bool isVisible=true;
  bool isVisible3=true;
  bool? isChecked =false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 10,),
            Center(child: Image.asset('asetimage/cuate.png',height:MediaQuery.of(context).size.height*0.25,width:306 ,)),
            
            Text('Sign Up',style: TextStyle(
              color: AppColors.text,fontSize: 20,fontWeight: FontWeight.w500
            ),),
            SizedBox(height: 5,),
             TextFormField(
                decoration: InputDecoration(
                  hintText: 'Full Name',
                  hintStyle: TextStyle(color: AppColors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.grey, width: 1),
                  ),
                  prefixIcon: Icon(Icons.mail_outline, color: AppColors.grey),
                ),
              ),
              SizedBox(height: 5,),
              
               TextFormField(
                decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: TextStyle(color: AppColors.grey),
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                    color: AppColors.grey,width: 1,
          
                  ), ),
                  prefixIcon: Icon(Icons.lock_outline),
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
               SizedBox(height: 5,),
        
               TextFormField(
                decoration: InputDecoration(
                  hintText: 'Password',
                  hintStyle: TextStyle(color: AppColors.grey),
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                    color: AppColors.grey,width: 1,
          
                  ), ),
                  prefixIcon: Icon(Icons.lock_outline),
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
               SizedBox(height: 5,),
        
               TextFormField(
                decoration: InputDecoration(
                  hintText: 'Confirm Password',
                  hintStyle: TextStyle(color: AppColors.grey),
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                    color: AppColors.grey,width: 1,
                     ), ),
                     prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon:  InkWell(
                    onTap: () {
                      setState(() {
                        isVisible3=!isVisible3;
                      });
                    },
                    child: Icon(isVisible3?Icons.visibility_off:Icons.visibility,color: AppColors.grey,))
                ),
                obscureText: isVisible3,
              ),
        
                Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: isChecked,
                        // activeColor: AppColors.orenge,
                        onChanged: (newBool) {
                          setState(() {
                            isChecked = newBool;
                          });
                        },
                      ),
                      Text(
                        'Remember Password',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
        
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ForgotPass1()),
                      );
                    },
                    child: Text(
                      'Forget Password ?',
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 11,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
        
              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SiginScreen(),));
                },
                child: Container(
                  height: 49,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.orenge,
                  ),
                  child: Center(
                    child: Text(
                      'Sign UP',
                      style: TextStyle(
                        color: AppColors.bgcolor,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: AppColors.grey,
                     thickness: 0.5, 
                     
                    
                    ),
                  ),
                  SizedBox(width: 5,),
                  Text(
                    'or Login With',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.grey,
                    ),
                  ),
                  SizedBox(width: 5,),
        
                  Expanded(
                    child: Divider(
                      color: AppColors.grey,
                     thickness: 0.5, 
                     
                    ),
                  )
                ],
              ),
              SizedBox(height: 15),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'asetimage/google_logo.png',
                    height: 24,
                    width: 23.52,
                  ),
                  SizedBox(width: 20),
                  Image.asset(
                    'asetimage/faceook_logo.png',
                    height: 24,
                    width: 23.52,
                  ),
                  SizedBox(width: 20),
                  Image.asset(
                    'asetimage/apple_logo.png',
                    height: 24,
                    width: 23.52,
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don’t have an account ?',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SiginScreen(),));
                    },
                    child: Text(
                      'Sign in',
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
          ]
        ),
      ),
    );
  }
}