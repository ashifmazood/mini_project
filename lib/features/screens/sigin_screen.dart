import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/bottom_navigation.dart/bottom_bar.dart';
import 'package:mini_project/features/screens/forgot_pass1.dart';
import 'package:mini_project/features/screens/mainScreens/home_screen.dart';
import 'package:mini_project/features/screens/sign_up_screen.dart';

class SiginScreen extends StatefulWidget {
  const SiginScreen({super.key});

  @override
  State<SiginScreen> createState() => _SiginScreenState();
}

bool? isChecked = false;

class _SiginScreenState extends State<SiginScreen> {
  bool isVisible = false;
  // final _fotmkey=GlobalKey<FormState>();
  // final _emailControler = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('asetimage/siginpic.png', height: MediaQuery.of(context).size.height*0.3, width: 345),
            SizedBox(height: 10),
            Center(
              child: Text(
                'Sigin',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              //controller: _emailControler,
              decoration: InputDecoration(
                hintText: 'Email',
                hintStyle: TextStyle(color: AppColors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.grey, width: 1),
                ),
                prefixIcon: Icon(Icons.mail_outline, color: AppColors.grey),
                
              ),
              // validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Please enter your email';
              //     }
              //     if (!value.contains('@') || !value.contains('.')) {
              //       return 'Please enter a valid email';
              //     }
              //     return null;
              //   },
              ),
          
            SizedBox(height: 10,),

            TextFormField(
              decoration: InputDecoration(
                hintText: 'Password',
                hintStyle: TextStyle(color: AppColors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: AppColors.grey, width: 1),
                ),
                suffixIcon: InkWell(
                  onTap: () {
                    setState(() {
                      isVisible = !isVisible;
                    });
                  },
                  child: Icon(
                    isVisible ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.grey,
                  ),
                ),
              ),
              // validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Please enter your password';
              //     }
              //     if (value.length>8) {
              //       return 'Your password is uncurrect';
              //     }
              //     return null;
              //   },
              obscureText: isVisible,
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
              //  setState(() {
                  // if (_fotmkey.currentState!.validate()) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => BottomBar(),));
                    //  ScaffoldMessenger.of(context).showSnackBar(
                     // const SnackBar(content: Text('Email is valid!')),
                      
                    
                  
                
             
               },
               
               //);
                
                  
              child: Container(
                height: 49,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.orenge,
                ),
                child: Center(
                  child: Text(
                    'Sign in',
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
                    
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen(),));
                  },
                  child: Text(
                    'Signup',
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
