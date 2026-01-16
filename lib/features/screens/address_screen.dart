import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/adding_address.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  Text('Add New Address',style: TextStyle(
                    fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                  ),)
              ],
            ),
            SizedBox(height: 10,),
            Image.asset('asetimage/mappic.png',height: 129,width:double.infinity,),
        SizedBox(height: 5,),
            Text('Address Type',style: TextStyle(
              fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.grey
            ),),

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height:41 ,
                  width:  MediaQuery.of(context).size.width*0.27,
                  decoration: BoxDecoration(
                    borderRadius:BorderRadius.circular(10),
                    color:  AppColors.blue
                  ),
                  child: Center(
                    child: Text('House',style: TextStyle(
                      color: AppColors.bgcolor,fontSize: 14,fontWeight: FontWeight.w500
                    ),),
                  ),
                ),

            
                Container(
                  height:41 ,
                  width:  MediaQuery.of(context).size.width*0.27,
                  decoration: BoxDecoration(
                    borderRadius:BorderRadius.circular(10),
                    color:  AppColors.light_grey
                  ),
                  child: Center(
                    child: Text('Office',style: TextStyle(
                      color: AppColors.grey,fontSize: 14,fontWeight: FontWeight.w500
                    ),),
                  ),
                ),
                
                Container(
                  height:41 ,
                  width: MediaQuery.of(context).size.width*0.27,
                  decoration: BoxDecoration(
                    borderRadius:BorderRadius.circular(10),
                    color:  AppColors.light_grey
                  ),
                  child: Center(
                    child: Text('Other',style: TextStyle(
                      color: AppColors.grey,fontSize: 14,fontWeight: FontWeight.w500
                    ),),
                  ),
                ),


              ],
            ),
                 Text('Full Name',style: TextStyle(
                  fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.grey
                 ),),
            TextFormField(
                decoration: InputDecoration(
                  
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: AppColors.grey, width: 1),
                  ),
                ),
              ),
              SizedBox(height: 5,),
               Text('House/Flat Number',style: TextStyle(
                  fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.grey
                 ),),
               TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                    color: AppColors.grey,width: 1,
          
                  ), ),
                )
              ),

               SizedBox(height: 5,),
               Text('Floor Number',style: TextStyle(
                  fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.grey
                 ),),
               TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                    color: AppColors.grey,width: 1,
          
                  ), ),
                )
              ),

               SizedBox(height: 5,),
               Text('Building Name',style: TextStyle(
                  fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.grey
                 ),),
               TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                    color: AppColors.grey,width: 1,
          
                  ), ),
                )
              ),

               SizedBox(height: 5,),
               Text('Contact Number',style: TextStyle(
                  fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.grey
                 ),),
               TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide(
                    color: AppColors.grey,width: 1,
          
                  ), ),
                )
              ),
                    SizedBox(height: 10,),
              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AddingAddress(),));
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
                        'Add Address',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize:20,
                          fontWeight: FontWeight.w600,
                        ),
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