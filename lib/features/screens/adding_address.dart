import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/payment_method.dart';

class AddingAddress extends StatefulWidget {
  const AddingAddress({super.key});

  @override
  State<AddingAddress> createState() => _AddingAddressState();
}

class _AddingAddressState extends State<AddingAddress> {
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
                    Text('Address',style: TextStyle(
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
                Stack(
                  children: [ Container(
                    height: 143,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius:BorderRadius.circular(10),color: AppColors.white,
                      border: Border.all(color: Colors.black,width: 1)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        children: [
                          Image.asset('asetimage/mapppic22.png',height: 129,width: 125,),
                          Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('House',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.grey),),
                              Text('Flat No.10 , 20th Floor ,\n Pratap Building',style: TextStyle(
                                fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                              ),)
                            ],
                          ),
                              ],
                      ),
                    ),
                  ),
                      
                        Positioned(
                          top: 10,
                          right: 10,
                          child: Image.asset('asetimage/delete.png',height: 25,width: 25,)),
                                          
                        Positioned(
                          bottom:10,
                          right: 10,
                          child: Container(
                            height: 38,
                            width: 114,
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                            color: AppColors.white,border: Border.all(color: Colors.black,width: 1)
                            ),
                            child: Center(
                              child: Text('Edit Address',style: TextStyle(
                                fontSize: 12,fontWeight: FontWeight.w400,color: AppColors.orenge
                              ),),
                            ),
                          ),
                        )
                  
                  ]
                ),
                SizedBox(height: MediaQuery.of(context).size.height*0.55,),
                 InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentMethod(),));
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
                          'Select Address',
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