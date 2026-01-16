import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';
import 'package:mini_project/features/screens/add_new_payment.dart';

class PaymentMethod extends StatefulWidget {
  const PaymentMethod({super.key});

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          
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
                SizedBox(height: 10,),
                Text('How Would You Like to Make Your Payment ?',style: TextStyle(
                  fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                ),),
        SizedBox(height: 20,),
                Row(
                  children: [
                    Image.asset('asetimage/payment.png',height: 20,width: 20,),
                     SizedBox(width: 10,),
                    Text('Pay With Card',style: TextStyle(
                      fontSize: 16,fontWeight: FontWeight.w600,color: AppColors.text
                    ),)
                  ],
                ),
                        SizedBox(height: 20,),
                Expanded(
                  child: ListView.builder(
                    itemCount: 6,
                    physics: AlwaysScrollableScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          height: 62,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black,width: 1),
                            color: AppColors.white
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset('asetimage/master_card.png',height: 25,width: 25,),
                                Column(mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Text('Master Card',style: TextStyle(
                                      fontSize: 14,fontWeight: FontWeight.w600,color: AppColors.text
                                    ),),
                                    Text('Not Active',style: TextStyle(
                                      fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
                                    ),)
                                  ],
                                ),
                                SizedBox(width: MediaQuery.of(context).size.width*0.3,),
                            
                                InkWell(
                                  onTap: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context) =>AddNewPayment(),));
                                  },
                                  child: Icon(Icons.arrow_forward_ios,color: AppColors.text,size: 30,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 10,)
                      ],
                    );
                  },),
                ),


                 Container(
                      height: 49,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.orenge,
                      ),
                      child: Center(
                        child: Text(
                          'Choose Payment Mehtod',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize:20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
        
        ],),
      ),
    );
  }
}