import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class AddNewPayment extends StatefulWidget {
  const AddNewPayment({super.key});

  @override
  State<AddNewPayment> createState() => _AddNewPaymentState();
}

class _AddNewPaymentState extends State<AddNewPayment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        
          children: [
            Row(
                    children: [
                      InkWell(
                        onTap: () {
                          
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.arrow_back_ios,size: 30,color:AppColors.orenge,)),
                         SizedBox(width: 20,),
                        Text('Payment Method',style: TextStyle(
                          fontSize: 20,fontWeight: FontWeight.w600,color: AppColors.text
                        ),)
                    ],
                  ),
                   SizedBox(height: 10,),
                  Text('Add Your New Cards',style: TextStyle(
                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                  ),),
                  SizedBox(height: 10,),
                  Container(
                    height: 173,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.reg,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Text('Current Balance',style: TextStyle(
                                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.bgcolor,
                                  ),),
                                  Text('\$4,570,80',style: TextStyle(
                                    fontSize: 20,fontWeight: FontWeight.w500,color: AppColors.bgcolor
                                  ),)
                                ],
                              ),
                              Column(
                                children: [
                                  Image.asset('asetimage/master_card.png',height: 40,width: 50,),
                                  Text('mastercard',style: TextStyle(
                                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.bgcolor
                                  ),)
                                ],
                              ),
                            ],
                          ),
                      
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('5296 7820 4820 9637',style: TextStyle(
                                fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.bgcolor
                              ),),
                      
                              Text('12/24',style: TextStyle(
                                fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.bgcolor
                              ),)
                            ],
                          )
                      
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),

                  Text('Card Holder Name',style: TextStyle(
                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                  ),),
                 TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide.none ),
                  fillColor: AppColors.white,
                  filled: true
                ),
                keyboardType: TextInputType.name,
              ),
              SizedBox(height: 10,),

              Text('Card Number',style: TextStyle(
                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                  ),),
                 TextFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide: BorderSide.none ),
                  fillColor: AppColors.white,
                  filled: true
                ),
                keyboardType: TextInputType.number,
              ),
                  SizedBox(height: 10,),
             Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text('MM/YY',style: TextStyle(
                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                  ),),
                 SizedBox(
                  width: MediaQuery.of(context).size.width*0.4,
                   child: TextFormField(
                                   decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),
                    borderSide: BorderSide.none ),
                    fillColor: AppColors.white,
                    filled: true
                                   ),
                                   keyboardType: TextInputType.number,
                                 ),
                 ),
                  ],
                ),

                 Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text('CVC',style: TextStyle(
                    fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                  ),),
                 SizedBox(
                  width: MediaQuery.of(context).size.width*0.4,
                   child: TextFormField(
                                   decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius:BorderRadius.circular(10),
                    borderSide:BorderSide.none ),
                    
                    fillColor: AppColors.white,
                    filled: true
                    ),
                    keyboardType: TextInputType.number,
                                 ),
                 ),
                  ],
                )
              ],
             ),
             SizedBox(height: MediaQuery.of(context).size.height*0.2,),

              Container(
                      height: 49,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.orenge,
                      ),
                      child: Center(
                        child: Text(
                          'Add Card',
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