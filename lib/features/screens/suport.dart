import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class Suport extends StatefulWidget {
  const Suport({super.key});

  @override
  State<Suport> createState() => _SuportState();
}

class _SuportState extends State<Suport> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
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
                            Text('Support',style: TextStyle(
                              fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                            ),)
                        ],
                      ),
                         SizedBox(height: 20,),
                          TextFormField(
                      decoration: InputDecoration(
                        hintText: 'search for your favourite, food',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none
                        ),
                        enabled: true,
                        focusColor: AppColors.grey,
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20),borderSide: BorderSide.none),
                        fillColor: Colors.grey.shade300,
                        filled: true,
                        prefixIcon: Icon(Icons.search, color: AppColors.text),
                        suffixIcon: Icon(Icons.mic_none_outlined, color: AppColors.text),
                      ),
                    ),
            SizedBox(height: 20,),
          
                 Row(mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Container(
                       height: 239,
                       width:165.11 ,
                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                       color: AppColors.offwhite,
                       ),
                       child: Column(mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Image.asset('asetimage/suport.png',width: 80,height:100 ,),
                          SizedBox(height: 5,),
                           Text('Get Start',style: TextStyle(
                             fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text
                           ),),
                           SizedBox(height: 5,),
                                      
                           Text('Get More Info\n   about app',style: TextStyle(
                             fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.grey
                           ),)
                         ],
                       ),
                     ),
                      Container(
                   height: 239,
                   width:165.11 ,
                   decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                   color: AppColors.bgcolor,
                   ),
                   child: Column(mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Image.asset('asetimage/suport.png',width: 80,height:100 ,),
                      SizedBox(height: 5,),
                       Text('Get Start',style: TextStyle(
                         fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text
                       ),),
                       SizedBox(height: 5,),
                                  
                       Text('Get More Info\n   about app',style: TextStyle(
                         fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.grey
                       ),)
                     ],
                   ),
                 ),
                   ],
                 ),
                    
                
                    
                 Row(mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Container(
                       height: 239,
                       width:165.11 ,
                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                       color: AppColors.bgcolor,
                       ),
                       child: Column(mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Image.asset('asetimage/suport.png',width: 80,height:100 ,),
                          SizedBox(height: 5,),
                           Text('Get Start',style: TextStyle(
                             fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text
                           ),),
                           SizedBox(height: 5,),
                                      
                           Text('Get More Info\n   about app',style: TextStyle(
                             fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.grey
                           ),)
                         ],
                       ),
                     ),
                      Container(
                   height: 239,
                   width:165.11 ,
                   decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                   color: AppColors.offwhite,
                   ),
                   child: Column(mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Image.asset('asetimage/suport.png',width: 80,height:100 ,),
                      SizedBox(height: 5,),
                       Text('Get Start',style: TextStyle(
                         fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text
                       ),),
                       SizedBox(height: 5,),
                                  
                       Text('Get More Info\n   about app',style: TextStyle(
                         fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.grey
                       ),)
                     ],
                   ),
                 ),
                   ],
                 ),
                    
                
        
                 SizedBox(height: 20,),
        
                 Row(mainAxisAlignment: MainAxisAlignment.start,
                   children: [
                     Text('Frequently Asked Questions',style: TextStyle(
                      fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text,
                     ),),
                   ],
                 ),
                 SizedBox(height: 10,),
          
                    ListView.separated(
                      itemCount: 10,
                      physics: AlwaysScrollableScrollPhysics(),
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      
                      itemBuilder: (context, index) {
                        return Container(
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
                            Text('What is this app for?',style: TextStyle(
                              fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.text
                            ),),
                                
                            Icon(Icons.keyboard_arrow_down_rounded,size: 40,color: AppColors.text,)
                          ],
                        ),
                      ),
                    );
                      }, 
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 20,);
                      }, )
            ],
          ),
        ),
      ),
    );
  }
}