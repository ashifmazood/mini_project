import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/mainScreens/home_screen.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
    bool isVisible2=true;
  bool isVisible=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                  },
                  child: Icon(Icons.arrow_back_ios,color: AppColors.orenge,size: 30,)),
        
                Text('Profile',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text),)
              ],
            ),
            SizedBox(height: 10,),
              Stack(
                children:[ CircleAvatar(radius: 100,backgroundColor:AppColors.grey,child:  Icon(Icons.person_2_outlined,size:200 ,color: AppColors.text, ),),
               Positioned(
                   bottom: 5,
                   right: 5,

                child: CircleAvatar(  backgroundColor: AppColors.bgcolor,child: Image.asset('asetimage/camera.png',height: 30,width: 30,)),
               )
              ]
              ),

              SizedBox(height: 30,),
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
              //SizedBox(height: 5,),
              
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
              // SizedBox(height: 5,),
        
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
       //  SizedBox(height: 5,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Phone Number',
                  hintStyle: TextStyle(color: AppColors.grey),
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                    color: AppColors.grey,width: 1,
          
                  ), ),
                  prefixIcon: Icon(Icons.lock_outline),
                  
                ),
                keyboardType: TextInputType.number,
              ),
                 SizedBox(height: 100,),
                Container(
                height: 49,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.orenge,
                ),
                child: Center(
                  child: Text(
                    'SAVE',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize:20,
                      fontWeight: FontWeight.w600,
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