import 'package:flutter/material.dart';
import 'package:mini_project/core/color.dart';

class PaymentSucses extends StatefulWidget {
  const PaymentSucses({super.key});

  @override
  State<PaymentSucses> createState() => _PaymentSucsesState();
}

class _PaymentSucsesState extends State<PaymentSucses> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: 50,),
            Image.asset('asetimage/payment_sucses.png',height: MediaQuery.of(context).size.height*0.4,width:300 ,),
            Text('Your Order Is Being Processed ',style: TextStyle(
              fontSize: 16,fontWeight: FontWeight.w500,color: AppColors.grey
            ),),
            Text('Please Check Your Notification, We \nJust Sent You A Message.',style: TextStyle(
              fontSize: 14,fontWeight: FontWeight.w500,color: AppColors.grey
            ),),
            SizedBox(height: 20,),
            Container(
                  height: 49,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.orenge,
                  ),
                  child: Center(
                    child: Text(
                      'Done',
                      style: TextStyle(
                        color: AppColors.bgcolor,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height*0.2,)
          ],
        ),
      ),
    );
  }
}