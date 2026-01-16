import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/settings_language.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
             SizedBox(height: 10,),
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.arrow_back_ios,size: 30,color:AppColors.orenge,)),
                         SizedBox(width: 20,),
                        Text('Setting',style: TextStyle(
                          fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                        ),)
                    ],
                  ),
                  SizedBox(height: 63,),
        
                  Container(
                    height:64 ,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black,width: 1),
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset('asetimage/setting icon1.png',height: 25,width: 25,),
                          Text('Change Password',style: TextStyle(
                            fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.text
                          ),),
                              SizedBox(width: MediaQuery.of(context).size.width*0.3,),
                          Icon(Icons.arrow_forward_ios_outlined,size: 30,color: AppColors.text,)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 13,),

                  Container(
                    height:64 ,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black,width: 1),
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset('asetimage/setting icon2.png',height: 25,width: 25,),
                          Text('Language',style: TextStyle(
                            fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.text
                          ),),
                              SizedBox(width: MediaQuery.of(context).size.width*0.2,),
                              Container(
                                height:21 ,
                                width: MediaQuery.of(context).size.width*0.2,
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                                color: AppColors.light_grey,
                                ),
                                child: Center(
                                  child: Text('English',style: TextStyle(
                                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                                  ),),
                                ),
                              ),
                          
                          InkWell(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsLang(),));
                            },
                            child: Icon(Icons.arrow_forward_ios_outlined,size: 30,color: AppColors.text,))
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 13,),

                  Container(
                    height:64 ,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black,width: 1),
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset('asetimage/setting icon3.png',height: 25,width: 25,),
                          Text('Notification',style: TextStyle(
                            fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.text
                          ),),
                              SizedBox(width: MediaQuery.of(context).size.width*0.2,),
                              Container(
                                height:21 ,
                                width: MediaQuery.of(context).size.width*0.1,
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                                color: AppColors.light_grey,
                                ),
                                child: Center(
                                  child: Text('on',style: TextStyle(
                                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                                  ),),
                                ),
                              ),
                          Icon(Icons.arrow_forward_ios_outlined,size: 30,color: AppColors.text,)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 13,),

                  Container(
                    height:64 ,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black,width: 1),
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset('asetimage/setting icon4.png',height: 25,width: 25,),
                          Text('Dark Mode',style: TextStyle(
                            fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.text
                          ),),
                              SizedBox(width: MediaQuery.of(context).size.width*0.2,),
                              Container(
                                height:21 ,
                                width: MediaQuery.of(context).size.width*0.1,
                                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                                color: AppColors.light_grey,
                                ),
                                child: Center(
                                  child: Text('off',style: TextStyle(
                                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                                  ),),
                                ),
                              ),
                          Icon(Icons.arrow_forward_ios_outlined,size: 30,color: AppColors.text,)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 13,),

                  Container(
                    height:64 ,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black,width: 1),
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset('asetimage/setting icon5.png',height: 25,width: 25,),
                          Text('Rate App',style: TextStyle(
                            fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.text
                          ),),
                              SizedBox(width: MediaQuery.of(context).size.width*0.3,),
                          Icon(Icons.arrow_forward_ios_outlined,size: 30,color: AppColors.text,)
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 13,),

                  Container(
                    height:64 ,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black,width: 1),
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset('asetimage/setting icon6.png',height: 25,width: 25,),
                          Text('Delete Account',style: TextStyle(
                            fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.text
                          ),),
                              SizedBox(width: MediaQuery.of(context).size.width*0.3,),
                          Icon(Icons.arrow_forward_ios_outlined,size: 30,color: AppColors.text,)
                        ],
                      ),
                    ),
                  )

          ],
        ),
      ),
    );
  }
}