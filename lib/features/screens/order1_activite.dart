import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class Order1Activite extends StatefulWidget {
  const Order1Activite({super.key});

  @override
  State<Order1Activite> createState() => _Order1ActiviteState();
}

class _Order1ActiviteState extends State<Order1Activite> {
  bool? isCheck1 = false;
  bool? isCheck2 = false;
  bool? isCheck3 = false;
  bool? isCheck4 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        
            SizedBox(height: 20,),
            Container(
                      height: 120,
                      width: MediaQuery.of(context).size.width*0.9,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),color: AppColors.white
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 100,
                              width: 146,
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(image: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf7zvuz1jw97PPUGB5aK40TF6pznqlY4ihMg&s')
                              ,fit: BoxFit.fill
                              )
                              ),
                            ),
                            
                            Column(crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Steak',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text),),
                                SizedBox(height: 10,),
                                Text('Slice Of Meat',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,color: AppColors.grey),)
                              ],
                            ),
                            SizedBox(width: 10,),
                        
                            Column(crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Image.asset('asetimage/paid.png',height: 20,width: 20,),
                                    SizedBox(width: 5,),
                                    Text('230',style: TextStyle(fontSize: 15.5,fontWeight: FontWeight.w800,color: AppColors.text),)
                                  ],
                                ),
                                Image.asset('asetimage/auto_delete.png',height: 20,width: 20,),
        
                                
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
        
                                Container(height:50 ,
                                width: double.infinity,
                                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black,width: 1))),
                                child: Center(
                                  child: Text('Order Summary',style: TextStyle(
                                    fontSize: 20,color: AppColors.text,fontWeight: FontWeight.w600
                                  ),),
                                ),
                ),
                SizedBox(height: 20,),
                Text('Order ID',style: TextStyle(
                  color: AppColors.text,fontSize: 16,fontWeight: FontWeight.w600
                ),),
                Text('#96572584631455',style: TextStyle(
                  fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                ),),
                SizedBox(height: 10,),
        
                 Text('Date & Time ',style: TextStyle(
                  color: AppColors.text,fontSize: 16,fontWeight: FontWeight.w600
                ),),
                Row(
                  children: [
                    Text('4/2/2024',style: TextStyle(
                      fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                    ),),
        
                    SizedBox(width: 20,),
                    Text('8:45PM',style: TextStyle(
                      fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                    ),),
                  ],
                ),
                SizedBox(height: 10,),
        
                 Text('Estimated Delivery Time',style: TextStyle(
                  color: AppColors.text,fontSize: 16,fontWeight: FontWeight.w600
                ),),
                Row(
                  children: [
                    Text('Delivery Time',style: TextStyle(
                      fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                    ),),SizedBox(width: 20,),
        
                    Text('30Min',style: TextStyle(
                      fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                    ),),
                  ],
                ),
                SizedBox(height: 10,),
        
                 Text('Delivery Address',style: TextStyle(
                  color: AppColors.text,fontSize: 16,fontWeight: FontWeight.w600
                ),),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Pick Your Address',style: TextStyle(
                      fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                    ),),
        
                    Text('Edit',style: TextStyle(
                      fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.orenge,decoration:TextDecoration.underline,decorationColor: AppColors.orenge
                    ),),
                  ],
                ),
        
                SizedBox(height: 10,),
        
                                Container(height:50 ,
                                width: double.infinity,
                                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black,width: 1))),
                                child: Center(
                                  child: Text('Payment Metod',style: TextStyle(
                                    fontSize: 20,color: AppColors.text,fontWeight: FontWeight.w600
                                  ),),
                                ),
                ),
        
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          shape: CircleBorder(side: BorderSide(color: AppColors.orenge,width: 2,)),
                          fillColor: null,
                          checkColor: AppColors.orenge,
                          side: BorderSide(color: AppColors.orenge),
                          focusColor: AppColors.orenge,
                            value: isCheck1,
                             activeColor: AppColors.bgcolor,
                            onChanged: (newbool44) {
                              setState(() {
                                isCheck1 = newbool44;
                              });
                            },
                          ),
                          Text('Cash On Delivery',style: TextStyle(
                          fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                        ),),
                      ],
                    ),
        
        
                     Row(
                      children: [
                        Checkbox(
                          shape: CircleBorder(side: BorderSide(color: AppColors.orenge,width: 2,)),
                          fillColor: null,
                          checkColor: AppColors.orenge,
                          side: BorderSide(color: AppColors.orenge),
                          focusColor: AppColors.orenge,
                            value: isCheck2,
                             activeColor: AppColors.bgcolor,
                            onChanged: (newbool44) {
                              setState(() {
                                isCheck2 = newbool44;
                              });
                            },
                          ),
                          Text('Online Payment',style: TextStyle(
                          fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                        ),),
                      ],
                    ),
                  ],
                ),

                 SizedBox(height: 10,),
        
                                Container(height:50 ,
                                width: double.infinity,
                                decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.black,width: 1))),
                                child: Center(
                                  child: Text('Deliver Method',style: TextStyle(
                                    fontSize: 20,color: AppColors.text,fontWeight: FontWeight.w600
                                  ),),
                                ),
                ),

                 Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          shape: CircleBorder(side: BorderSide(color: AppColors.orenge,width: 2,)),
                          fillColor: null,
                          checkColor: AppColors.orenge,
                          side: BorderSide(color: AppColors.orenge),
                          focusColor: AppColors.orenge,
                            value: isCheck3,
                             activeColor: AppColors.bgcolor,
                            onChanged: (newbool44) {
                              setState(() {
                                isCheck3 = newbool44;
                              });
                            },
                          ),
                          Text('Delivery',style: TextStyle(
                          fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                        ),),
                      ],
                    ),
        
        
                     Row(
                      children: [
                        Checkbox(
                          shape: CircleBorder(side: BorderSide(color: AppColors.orenge,width: 2,)),
                          fillColor: null,
                          checkColor: AppColors.orenge,
                          side: BorderSide(color: AppColors.orenge),
                          focusColor: AppColors.orenge,
                            value: isCheck4,
                             activeColor: AppColors.bgcolor,
                            onChanged: (newbool44) {
                              setState(() {
                                isCheck4 = newbool44;
                              });
                            },
                          ),
                          Text('Pick Up',style: TextStyle(
                          fontWeight: FontWeight.w500,fontSize: 14,color: AppColors.grey
                        ),),
                      ],
                    ),
                  ],
                ),

                 SizedBox(height: 10,),
            Image.asset('asetimage/mappic.png',height: 129,width:double.infinity,),

          ],
        ),
      ),
    );
  }
}